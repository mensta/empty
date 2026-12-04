//! Instruction set and binary encoding.
//!
//! A program image is the 4-byte magic `B V M 0x01` followed by code.
//! Every instruction is one opcode byte followed by an optional
//! little-endian operand. Jump/call targets are absolute byte offsets
//! into the code section (i.e. offset 0 is the first byte after the magic).

/// File magic: "BVM" + format version 1.
pub const MAGIC: [u8; 4] = *b"BVM\x01";

/// Operand encoding that follows an opcode byte.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum Operand {
    None,
    /// 8-bit signed immediate.
    I8,
    /// 64-bit signed immediate.
    I64,
    /// 8-bit unsigned index (local slot).
    U8,
    /// 16-bit unsigned index (memory cell).
    U16,
    /// 32-bit unsigned code offset.
    Addr,
}

impl Operand {
    pub fn size(self) -> usize {
        match self {
            Operand::None => 0,
            Operand::I8 | Operand::U8 => 1,
            Operand::U16 => 2,
            Operand::Addr => 4,
            Operand::I64 => 8,
        }
    }
}

macro_rules! opcodes {
    ($( $name:ident = $code:literal, $mn:literal, $operand:ident, $doc:literal; )*) => {
        #[repr(u8)]
        #[derive(Clone, Copy, PartialEq, Eq, Debug)]
        pub enum Op { $( #[doc = $doc] $name = $code ),* }

        impl Op {
            pub const ALL: &'static [Op] = &[ $( Op::$name ),* ];

            pub fn from_byte(b: u8) -> Option<Op> {
                match b { $( $code => Some(Op::$name), )* _ => None }
            }
            pub fn from_mnemonic(s: &str) -> Option<Op> {
                match s { $( $mn => Some(Op::$name), )* _ => None }
            }
            pub fn mnemonic(self) -> &'static str {
                match self { $( Op::$name => $mn ),* }
            }
            pub fn operand(self) -> Operand {
                match self { $( Op::$name => Operand::$operand ),* }
            }
            pub fn doc(self) -> &'static str {
                match self { $( Op::$name => $doc ),* }
            }
        }
    };
}

opcodes! {
    // control
    Halt   = 0x00, "halt",   None, "stop execution";
    Nop    = 0x01, "nop",    None, "do nothing";
    // stack
    Push   = 0x02, "push",   I64,  "( -- n ) push 64-bit immediate";
    Push8  = 0x03, "push8",  I8,   "( -- n ) push sign-extended 8-bit immediate";
    Pop    = 0x04, "pop",    None, "( a -- )";
    Dup    = 0x05, "dup",    None, "( a -- a a )";
    Swap   = 0x06, "swap",   None, "( a b -- b a )";
    Over   = 0x07, "over",   None, "( a b -- a b a )";
    // arithmetic (wrapping, 64-bit signed)
    Add    = 0x10, "add",    None, "( a b -- a+b )";
    Sub    = 0x11, "sub",    None, "( a b -- a-b )";
    Mul    = 0x12, "mul",    None, "( a b -- a*b )";
    Div    = 0x13, "div",    None, "( a b -- a/b ) traps on b=0";
    Mod    = 0x14, "mod",    None, "( a b -- a%b ) traps on b=0";
    Neg    = 0x15, "neg",    None, "( a -- -a )";
    // bitwise
    And    = 0x20, "and",    None, "( a b -- a&b )";
    Or     = 0x21, "or",     None, "( a b -- a|b )";
    Xor    = 0x22, "xor",    None, "( a b -- a^b )";
    Not    = 0x23, "not",    None, "( a -- ~a )";
    Shl    = 0x24, "shl",    None, "( a n -- a<<(n&63) )";
    Shr    = 0x25, "shr",    None, "( a n -- a>>(n&63) ) arithmetic";
    // comparison (push 1 or 0)
    Eq     = 0x30, "eq",     None, "( a b -- a==b )";
    Ne     = 0x31, "ne",     None, "( a b -- a!=b )";
    Lt     = 0x32, "lt",     None, "( a b -- a<b )";
    Le     = 0x33, "le",     None, "( a b -- a<=b )";
    Gt     = 0x34, "gt",     None, "( a b -- a>b )";
    Ge     = 0x35, "ge",     None, "( a b -- a>=b )";
    // control flow
    Jmp    = 0x40, "jmp",    Addr, "jump to address";
    Jz     = 0x41, "jz",     Addr, "( c -- ) jump if c == 0";
    Jnz    = 0x42, "jnz",    Addr, "( c -- ) jump if c != 0";
    Call   = 0x43, "call",   Addr, "push a call frame and jump";
    Ret    = 0x44, "ret",    None, "pop the call frame and return";
    // storage
    Load   = 0x50, "load",   U8,   "( -- v ) read local slot of the current frame";
    Store  = 0x51, "store",  U8,   "( v -- ) write local slot of the current frame";
    Gload  = 0x52, "gload",  U16,  "( -- v ) read memory cell (static address)";
    Gstore = 0x53, "gstore", U16,  "( v -- ) write memory cell (static address)";
    Mload  = 0x54, "mload",  None, "( addr -- v ) read memory cell";
    Mstore = 0x55, "mstore", None, "( v addr -- ) write memory cell";
    // I/O
    Print  = 0x60, "print",  None, "( n -- ) write n in decimal plus newline";
    Putc   = 0x61, "putc",   None, "( c -- ) write Unicode scalar value c";
}

/// A decoded instruction.
#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub struct Instr {
    pub op: Op,
    /// Operand value (0 when the opcode has none).
    pub arg: i64,
    /// Offset of the next instruction.
    pub next: usize,
}

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
pub enum DecodeError {
    /// `pc` is past the end of the code.
    OutOfBounds,
    BadOpcode(u8),
    /// The operand runs past the end of the code.
    Truncated(Op),
}

/// Decode the instruction at `pc`.
#[inline]
pub fn decode(code: &[u8], pc: usize) -> Result<Instr, DecodeError> {
    let byte = *code.get(pc).ok_or(DecodeError::OutOfBounds)?;
    let op = Op::from_byte(byte).ok_or(DecodeError::BadOpcode(byte))?;
    let start = pc + 1;
    let next = start + op.operand().size();
    let raw = code.get(start..next).ok_or(DecodeError::Truncated(op))?;
    let arg = match op.operand() {
        Operand::None => 0,
        Operand::I8 => raw[0] as i8 as i64,
        Operand::U8 => raw[0] as i64,
        Operand::U16 => u16::from_le_bytes([raw[0], raw[1]]) as i64,
        Operand::Addr => u32::from_le_bytes([raw[0], raw[1], raw[2], raw[3]]) as i64,
        Operand::I64 => i64::from_le_bytes(raw.try_into().unwrap()),
    };
    Ok(Instr { op, arg, next })
}

/// Strip and validate the image header, returning the code section.
pub fn code_section(image: &[u8]) -> Option<&[u8]> {
    image.strip_prefix(&MAGIC)
}
