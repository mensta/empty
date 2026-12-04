//! Disassembler: program image → text the assembler accepts again.

use crate::opcode::{code_section, decode, DecodeError, Operand};
use std::collections::BTreeSet;
use std::fmt::Write;

/// Disassemble a program image. Jump targets that land on an instruction
/// boundary become `L_xxxx` labels; each line carries its offset and raw
/// bytes as a trailing comment.
pub fn disassemble(image: &[u8]) -> Result<String, String> {
    let code = code_section(image).ok_or("not a BVM image (bad magic)")?;

    let mut instrs = Vec::new();
    let mut pc = 0;
    while pc < code.len() {
        let ins = decode(code, pc).map_err(|e| match e {
            DecodeError::BadOpcode(b) => format!("invalid opcode 0x{b:02x} at 0x{pc:04x}"),
            DecodeError::Truncated(op) => format!("truncated operand for `{}` at 0x{pc:04x}", op.mnemonic()),
            DecodeError::OutOfBounds => unreachable!(),
        })?;
        instrs.push((pc, ins));
        pc = ins.next;
    }

    let boundaries: BTreeSet<usize> = instrs.iter().map(|(pc, _)| *pc).collect();
    let targets: BTreeSet<usize> = instrs
        .iter()
        .filter(|(_, ins)| ins.op.operand() == Operand::Addr)
        .map(|(_, ins)| ins.arg as usize)
        .filter(|t| boundaries.contains(t) || *t == code.len())
        .collect();

    let mut out = String::new();
    for (pc, ins) in &instrs {
        if targets.contains(pc) {
            writeln!(out, "L_{pc:04x}:").unwrap();
        }
        let text = match ins.op.operand() {
            Operand::None => ins.op.mnemonic().to_string(),
            Operand::Addr if targets.contains(&(ins.arg as usize)) => {
                format!("{} L_{:04x}", ins.op.mnemonic(), ins.arg)
            }
            _ => format!("{} {}", ins.op.mnemonic(), ins.arg),
        };
        let bytes: Vec<String> = code[*pc..ins.next].iter().map(|b| format!("{b:02x}")).collect();
        writeln!(out, "    {text:<28}; {pc:04x}: {}", bytes.join(" ")).unwrap();
    }
    if targets.contains(&code.len()) {
        writeln!(out, "L_{:04x}:", code.len()).unwrap();
    }
    Ok(out)
}
