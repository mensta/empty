//! BVM — a small stack-based bytecode VM with its own instruction set.
//!
//! * [`opcode`] — the instruction set and binary encoding
//! * [`asm`]    — text assembler (`.basm` → bytecode)
//! * [`disasm`] — disassembler (bytecode → re-assemblable text)
//! * [`vm`]     — the interpreter
//!
//! The core has no dependencies and no platform assumptions beyond `std`
//! collections/formatting, so it builds unchanged for
//! `wasm32-unknown-unknown`; the JS bindings live in `wasm.rs`.

pub mod asm;
pub mod disasm;
pub mod opcode;
pub mod vm;

#[cfg(target_arch = "wasm32")]
mod wasm;

pub use asm::{assemble, AsmError};
pub use disasm::disassemble;
pub use opcode::{Op, MAGIC};
pub use vm::{Vm, VmError, VmErrorKind};
