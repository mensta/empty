//! The interpreter.

use crate::opcode::{code_section, decode, DecodeError, Op};
use std::fmt;
use std::io::Write;

pub const STACK_MAX: usize = 1 << 16;
pub const FRAMES_MAX: usize = 10_000;
pub const MEMORY_CELLS: usize = 1 << 16;
pub const DEFAULT_MAX_STEPS: u64 = 100_000_000;

#[derive(Clone, PartialEq, Eq, Debug)]
pub enum VmErrorKind {
    BadMagic,
    BadOpcode(u8),
    TruncatedOperand(&'static str),
    PcOutOfBounds,
    StackUnderflow,
    StackOverflow,
    CallStackUnderflow,
    CallStackOverflow,
    DivisionByZero,
    MemoryOutOfBounds(i64),
    InvalidChar(i64),
    StepLimit(u64),
    Io(String),
}

/// A trap: what went wrong and at which code offset.
#[derive(Clone, PartialEq, Eq, Debug)]
pub struct VmError {
    pub kind: VmErrorKind,
    pub pc: usize,
}

impl fmt::Display for VmError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        use VmErrorKind::*;
        match &self.kind {
            BadMagic => return write!(f, "not a BVM image (bad magic)"),
            BadOpcode(b) => write!(f, "invalid opcode 0x{b:02x}")?,
            TruncatedOperand(m) => write!(f, "truncated operand for `{m}`")?,
            PcOutOfBounds => write!(f, "program counter ran outside the code (missing `halt`?)")?,
            StackUnderflow => write!(f, "stack underflow")?,
            StackOverflow => write!(f, "stack overflow (limit {STACK_MAX})")?,
            CallStackUnderflow => write!(f, "`ret` with no active call")?,
            CallStackOverflow => write!(f, "call stack overflow (limit {FRAMES_MAX})")?,
            DivisionByZero => write!(f, "division by zero")?,
            MemoryOutOfBounds(a) => write!(f, "memory address {a} out of bounds (0..{MEMORY_CELLS})")?,
            InvalidChar(c) => write!(f, "{c} is not a Unicode scalar value")?,
            StepLimit(n) => write!(f, "step limit of {n} exceeded")?,
            Io(e) => write!(f, "output error: {e}")?,
        }
        write!(f, " at pc=0x{:04x}", self.pc)
    }
}

impl std::error::Error for VmError {}

struct Frame {
    ret: usize,
    /// Index into `locals` where this frame's slots start.
    base: usize,
}

pub struct Vm<'a> {
    code: &'a [u8],
    pc: usize,
    stack: Vec<i64>,
    frames: Vec<Frame>,
    /// Local slots of all active frames, back to back.
    locals: Vec<i64>,
    base: usize,
    /// Allocated lazily on first write.
    memory: Vec<i64>,
    steps: u64,
    max_steps: u64,
}

impl<'a> Vm<'a> {
    /// Create a VM for a program image (magic header + code).
    pub fn new(image: &'a [u8]) -> Result<Self, VmError> {
        let code = code_section(image).ok_or(VmError { kind: VmErrorKind::BadMagic, pc: 0 })?;
        Ok(Vm {
            code,
            pc: 0,
            stack: Vec::new(),
            frames: Vec::new(),
            locals: Vec::new(),
            base: 0,
            memory: Vec::new(),
            steps: 0,
            max_steps: DEFAULT_MAX_STEPS,
        })
    }

    /// Limit the number of executed instructions (guards against infinite loops).
    pub fn with_max_steps(mut self, max_steps: u64) -> Self {
        self.max_steps = max_steps;
        self
    }

    pub fn stack(&self) -> &[i64] {
        &self.stack
    }
    pub fn steps(&self) -> u64 {
        self.steps
    }
    pub fn pc(&self) -> usize {
        self.pc
    }

    /// Run until `halt` or a trap. Program output goes to `out`.
    pub fn run(&mut self, out: &mut dyn Write) -> Result<(), VmError> {
        loop {
            let pc = self.pc;
            match self.step(out) {
                Ok(true) => {}
                Ok(false) => return Ok(()),
                Err(kind) => return Err(VmError { kind, pc }),
            }
        }
    }

    #[inline]
    fn pop(&mut self) -> Result<i64, VmErrorKind> {
        self.stack.pop().ok_or(VmErrorKind::StackUnderflow)
    }

    #[inline]
    fn push(&mut self, v: i64) -> Result<(), VmErrorKind> {
        if self.stack.len() >= STACK_MAX {
            return Err(VmErrorKind::StackOverflow);
        }
        self.stack.push(v);
        Ok(())
    }

    #[inline]
    fn binary(&mut self, f: impl FnOnce(i64, i64) -> i64) -> Result<(), VmErrorKind> {
        let b = self.pop()?;
        let a = self.pop()?;
        self.stack.push(f(a, b));
        Ok(())
    }

    fn mem_index(addr: i64) -> Result<usize, VmErrorKind> {
        usize::try_from(addr)
            .ok()
            .filter(|&a| a < MEMORY_CELLS)
            .ok_or(VmErrorKind::MemoryOutOfBounds(addr))
    }

    fn mem_read(&self, addr: i64) -> Result<i64, VmErrorKind> {
        let i = Self::mem_index(addr)?;
        Ok(self.memory.get(i).copied().unwrap_or(0))
    }

    fn mem_write(&mut self, addr: i64, v: i64) -> Result<(), VmErrorKind> {
        let i = Self::mem_index(addr)?;
        if i >= self.memory.len() {
            self.memory.resize(i + 1, 0);
        }
        self.memory[i] = v;
        Ok(())
    }

    /// Execute one instruction. Returns `Ok(false)` on `halt`.
    fn step(&mut self, out: &mut dyn Write) -> Result<bool, VmErrorKind> {
        if self.steps >= self.max_steps {
            return Err(VmErrorKind::StepLimit(self.max_steps));
        }
        let ins = decode(self.code, self.pc).map_err(|e| match e {
            DecodeError::OutOfBounds => VmErrorKind::PcOutOfBounds,
            DecodeError::BadOpcode(b) => VmErrorKind::BadOpcode(b),
            DecodeError::Truncated(op) => VmErrorKind::TruncatedOperand(op.mnemonic()),
        })?;
        self.steps += 1;
        self.pc = ins.next;
        let arg = ins.arg;

        match ins.op {
            Op::Halt => return Ok(false),
            Op::Nop => {}

            Op::Push | Op::Push8 => self.push(arg)?,
            Op::Pop => {
                self.pop()?;
            }
            Op::Dup => {
                let a = *self.stack.last().ok_or(VmErrorKind::StackUnderflow)?;
                self.push(a)?;
            }
            Op::Swap => {
                let n = self.stack.len();
                if n < 2 {
                    return Err(VmErrorKind::StackUnderflow);
                }
                self.stack.swap(n - 1, n - 2);
            }
            Op::Over => {
                let n = self.stack.len();
                if n < 2 {
                    return Err(VmErrorKind::StackUnderflow);
                }
                self.push(self.stack[n - 2])?;
            }

            Op::Add => self.binary(i64::wrapping_add)?,
            Op::Sub => self.binary(i64::wrapping_sub)?,
            Op::Mul => self.binary(i64::wrapping_mul)?,
            Op::Div | Op::Mod => {
                let b = self.pop()?;
                let a = self.pop()?;
                if b == 0 {
                    return Err(VmErrorKind::DivisionByZero);
                }
                self.stack.push(if ins.op == Op::Div { a.wrapping_div(b) } else { a.wrapping_rem(b) });
            }
            Op::Neg => {
                let a = self.pop()?;
                self.stack.push(a.wrapping_neg());
            }

            Op::And => self.binary(|a, b| a & b)?,
            Op::Or => self.binary(|a, b| a | b)?,
            Op::Xor => self.binary(|a, b| a ^ b)?,
            Op::Not => {
                let a = self.pop()?;
                self.stack.push(!a);
            }
            Op::Shl => self.binary(|a, n| a.wrapping_shl(n as u32))?,
            Op::Shr => self.binary(|a, n| a.wrapping_shr(n as u32))?,

            Op::Eq => self.binary(|a, b| (a == b) as i64)?,
            Op::Ne => self.binary(|a, b| (a != b) as i64)?,
            Op::Lt => self.binary(|a, b| (a < b) as i64)?,
            Op::Le => self.binary(|a, b| (a <= b) as i64)?,
            Op::Gt => self.binary(|a, b| (a > b) as i64)?,
            Op::Ge => self.binary(|a, b| (a >= b) as i64)?,

            Op::Jmp => self.pc = arg as usize,
            Op::Jz => {
                if self.pop()? == 0 {
                    self.pc = arg as usize;
                }
            }
            Op::Jnz => {
                if self.pop()? != 0 {
                    self.pc = arg as usize;
                }
            }
            Op::Call => {
                if self.frames.len() >= FRAMES_MAX {
                    return Err(VmErrorKind::CallStackOverflow);
                }
                self.frames.push(Frame { ret: self.pc, base: self.base });
                self.base = self.locals.len();
                self.pc = arg as usize;
            }
            Op::Ret => {
                let frame = self.frames.pop().ok_or(VmErrorKind::CallStackUnderflow)?;
                self.locals.truncate(self.base);
                self.base = frame.base;
                self.pc = frame.ret;
            }

            Op::Load => {
                let v = self.locals.get(self.base + arg as usize).copied().unwrap_or(0);
                self.push(v)?;
            }
            Op::Store => {
                let v = self.pop()?;
                let i = self.base + arg as usize;
                if i >= self.locals.len() {
                    self.locals.resize(i + 1, 0);
                }
                self.locals[i] = v;
            }
            Op::Gload => {
                let v = self.mem_read(arg)?;
                self.push(v)?;
            }
            Op::Gstore => {
                let v = self.pop()?;
                self.mem_write(arg, v)?;
            }
            Op::Mload => {
                let addr = self.pop()?;
                let v = self.mem_read(addr)?;
                self.stack.push(v);
            }
            Op::Mstore => {
                let addr = self.pop()?;
                let v = self.pop()?;
                self.mem_write(addr, v)?;
            }

            Op::Print => {
                let v = self.pop()?;
                writeln!(out, "{v}").map_err(|e| VmErrorKind::Io(e.to_string()))?;
            }
            Op::Putc => {
                let v = self.pop()?;
                let c = u32::try_from(v)
                    .ok()
                    .and_then(char::from_u32)
                    .ok_or(VmErrorKind::InvalidChar(v))?;
                let mut buf = [0u8; 4];
                out.write_all(c.encode_utf8(&mut buf).as_bytes())
                    .map_err(|e| VmErrorKind::Io(e.to_string()))?;
            }
        }
        Ok(true)
    }
}
