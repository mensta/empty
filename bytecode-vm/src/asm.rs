//! Assembler: `.basm` text → program image.
//!
//! ```text
//! ; comment
//! label:              ; labels name code offsets
//!     push 42         ; decimal, 0x hex, or 'c' char literal
//!     jmp label       ; jump/call operands are labels or raw offsets
//!     puts "hi\n"     ; macro: expands to push/putc pairs
//! ```
//!
//! `push` picks the compact 2-byte `push8` encoding when the value fits.

use crate::opcode::{Op, Operand, MAGIC};
use std::collections::HashMap;
use std::fmt;

#[derive(Clone, PartialEq, Eq, Debug)]
pub struct AsmError {
    pub line: usize,
    pub msg: String,
}

impl fmt::Display for AsmError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "line {}: {}", self.line, self.msg)
    }
}

impl std::error::Error for AsmError {}

fn err<T>(line: usize, msg: impl Into<String>) -> Result<T, AsmError> {
    Err(AsmError { line, msg: msg.into() })
}

/// Cut a trailing `; comment`, ignoring `;` inside quotes.
fn strip_comment(line: &str) -> &str {
    let mut quote: Option<char> = None;
    let mut escaped = false;
    for (i, c) in line.char_indices() {
        match quote {
            Some(_) if escaped => escaped = false,
            Some(_) if c == '\\' => escaped = true,
            Some(q) if c == q => quote = None,
            Some(_) => {}
            None if c == '"' || c == '\'' => quote = Some(c),
            None if c == ';' => return &line[..i],
            None => {}
        }
    }
    line
}

fn is_ident(s: &str) -> bool {
    let mut chars = s.chars();
    matches!(chars.next(), Some(c) if c.is_ascii_alphabetic() || c == '_' || c == '.')
        && chars.all(|c| c.is_ascii_alphanumeric() || c == '_' || c == '.')
}

/// Decode the body of a quoted literal (escapes: `\n \t \r \0 \\ \' \"`).
fn unescape(body: &str) -> Result<Vec<char>, String> {
    let mut out = Vec::new();
    let mut chars = body.chars();
    while let Some(c) = chars.next() {
        if c != '\\' {
            out.push(c);
            continue;
        }
        out.push(match chars.next() {
            Some('n') => '\n',
            Some('t') => '\t',
            Some('r') => '\r',
            Some('0') => '\0',
            Some(c @ ('\\' | '\'' | '"')) => c,
            Some(c) => return Err(format!("unknown escape `\\{c}`")),
            None => return Err("dangling `\\`".into()),
        });
    }
    Ok(out)
}

fn parse_int(tok: &str) -> Result<i64, String> {
    if tok.len() >= 2 && tok.starts_with('\'') && tok.ends_with('\'') {
        let chars = unescape(&tok[1..tok.len() - 1])?;
        return match chars.as_slice() {
            [c] => Ok(*c as i64),
            _ => Err(format!("char literal {tok} must contain exactly one character")),
        };
    }
    let (neg, digits) = match tok.strip_prefix('-') {
        Some(rest) => (true, rest),
        None => (false, tok),
    };
    let magnitude = match digits.strip_prefix("0x").or_else(|| digits.strip_prefix("0X")) {
        Some(hex) => i128::from_str_radix(hex, 16),
        None => digits.parse::<i128>(),
    }
    .map_err(|_| format!("invalid number `{tok}`"))?;
    let value = if neg { -magnitude } else { magnitude };
    // Accept the full u64 range for hex so bit patterns like 0xffff_ffff_ffff_ffff work.
    if value >= i64::MIN as i128 && value <= i64::MAX as i128 {
        Ok(value as i64)
    } else if !neg && value <= u64::MAX as i128 {
        Ok(value as u64 as i64)
    } else {
        Err(format!("number `{tok}` does not fit in 64 bits"))
    }
}

enum Arg {
    None,
    Int(i64),
    Label(String),
}

struct Item {
    line: usize,
    op: Op,
    arg: Arg,
}

fn push_op(v: i64) -> Op {
    if i8::try_from(v).is_ok() {
        Op::Push8
    } else {
        Op::Push
    }
}

/// Assemble source text into a program image (magic header + code).
pub fn assemble(src: &str) -> Result<Vec<u8>, AsmError> {
    let mut items: Vec<Item> = Vec::new();
    let mut labels: HashMap<String, usize> = HashMap::new();
    let mut offset = 0usize;

    // Pass 1: parse, size every instruction, record label offsets.
    for (idx, raw) in src.lines().enumerate() {
        let line = idx + 1;
        let mut rest = strip_comment(raw).trim();

        // Leading `label:` definitions.
        while let Some(colon) = rest.find(':') {
            let name = rest[..colon].trim();
            if !is_ident(name) {
                break;
            }
            if Op::from_mnemonic(&name.to_ascii_lowercase()).is_some() {
                return err(line, format!("`{name}` is a mnemonic and cannot be a label"));
            }
            if labels.insert(name.to_string(), offset).is_some() {
                return err(line, format!("duplicate label `{name}`"));
            }
            rest = rest[colon + 1..].trim();
        }
        if rest.is_empty() {
            continue;
        }

        let (word, operand) = match rest.find(char::is_whitespace) {
            Some(i) => (&rest[..i], rest[i..].trim()),
            None => (rest, ""),
        };
        let mnemonic = word.to_ascii_lowercase();

        // `puts "text"` macro.
        if mnemonic == "puts" {
            if operand.len() < 2 || !operand.starts_with('"') || !operand.ends_with('"') {
                return err(line, "`puts` expects a double-quoted string");
            }
            let chars = unescape(&operand[1..operand.len() - 1]).map_err(|msg| AsmError { line, msg })?;
            for c in chars {
                let op = push_op(c as i64);
                offset += 1 + op.operand().size() + 1;
                items.push(Item { line, op, arg: Arg::Int(c as i64) });
                items.push(Item { line, op: Op::Putc, arg: Arg::None });
            }
            continue;
        }

        let Some(mut op) = Op::from_mnemonic(&mnemonic) else {
            return err(line, format!("unknown mnemonic `{word}`"));
        };

        let arg = match op.operand() {
            Operand::None => {
                if !operand.is_empty() {
                    return err(line, format!("`{mnemonic}` takes no operand"));
                }
                Arg::None
            }
            _ if operand.is_empty() => return err(line, format!("`{mnemonic}` needs an operand")),
            Operand::Addr if is_ident(operand) => Arg::Label(operand.to_string()),
            kind => {
                let v = parse_int(operand).map_err(|msg| AsmError { line, msg })?;
                if op == Op::Push {
                    op = push_op(v);
                }
                let (lo, hi) = match kind {
                    Operand::I8 => (i8::MIN as i64, i8::MAX as i64),
                    Operand::U8 => (0, u8::MAX as i64),
                    Operand::U16 => (0, u16::MAX as i64),
                    Operand::Addr => (0, u32::MAX as i64),
                    _ => (i64::MIN, i64::MAX),
                };
                if op.operand() == kind && !(lo..=hi).contains(&v) {
                    return err(line, format!("operand {v} out of range for `{mnemonic}` ({lo}..={hi})"));
                }
                Arg::Int(v)
            }
        };

        offset += 1 + op.operand().size();
        items.push(Item { line, op, arg });
    }

    if offset > u32::MAX as usize {
        return err(0, "program too large");
    }

    // Pass 2: emit.
    let mut out = Vec::with_capacity(MAGIC.len() + offset);
    out.extend_from_slice(&MAGIC);
    for item in &items {
        out.push(item.op as u8);
        let v = match &item.arg {
            Arg::None => continue,
            Arg::Int(v) => *v,
            Arg::Label(name) => match labels.get(name) {
                Some(&target) => target as i64,
                None => return err(item.line, format!("undefined label `{name}`")),
            },
        };
        match item.op.operand() {
            Operand::None => {}
            Operand::I8 | Operand::U8 => out.push(v as u8),
            Operand::U16 => out.extend_from_slice(&(v as u16).to_le_bytes()),
            Operand::Addr => out.extend_from_slice(&(v as u32).to_le_bytes()),
            Operand::I64 => out.extend_from_slice(&v.to_le_bytes()),
        }
    }
    Ok(out)
}
