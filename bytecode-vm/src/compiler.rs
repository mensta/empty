//! Compiler for BVC, a small C-like language, targeting BVM.
//!
//! ```text
//! fn fib(n) {
//!     if n < 2 { return n; }
//!     return fib(n - 1) + fib(n - 2);
//! }
//! let i = 0;
//! while i < 10 { print(fib(i)); i += 1; }
//! ```
//!
//! Pipeline: source → tokens ([`lex`]) → AST ([`Parser`]) → BVM assembly text
//! ([`Gen`]) → image (the regular assembler). Going through assembly keeps the
//! code generator small and makes its output readable (`bvm emit-asm`).
//!
//! Every value is a 64-bit signed integer. Top-level statements form the main
//! program; `let` at the top level (outside any block) declares a global that
//! functions can see, every other `let` is a block-scoped local.

use std::collections::HashMap;
use std::fmt::{self, Write as _};

/// Limits that keep the recursive parser and code generator within the native
/// stack whatever the input: nesting of blocks, parentheses, calls and unary
/// operators, and the number of binary operators in one expression.
const MAX_DEPTH: usize = 100;
const MAX_OPERATORS: usize = 500;
/// Local slots per call frame (the operand of `load`/`store` is one byte).
const MAX_LOCALS: usize = 256;
/// Globals are allocated downwards from the last memory cell, leaving the low
/// addresses free for `peek`/`poke`.
const GLOBAL_TOP: usize = crate::vm::MEMORY_CELLS - 1;

#[derive(Clone, PartialEq, Eq, Debug)]
pub struct CompileError {
    pub line: usize,
    pub col: usize,
    pub msg: String,
}

impl fmt::Display for CompileError {
    fn fmt(&self, f: &mut fmt::Formatter<'_>) -> fmt::Result {
        write!(f, "line {}, column {}: {}", self.line, self.col, self.msg)
    }
}

impl std::error::Error for CompileError {}

type Result<T> = std::result::Result<T, CompileError>;

#[derive(Clone, Copy, PartialEq, Eq, Debug)]
struct Pos {
    line: usize,
    col: usize,
}

fn err<T>(pos: Pos, msg: impl Into<String>) -> Result<T> {
    Err(CompileError { line: pos.line, col: pos.col, msg: msg.into() })
}

// ---------------------------------------------------------------- lexer --

#[derive(Clone, PartialEq, Debug)]
enum Tok {
    /// Integer literal. `wide` marks hex literals, which may use all 64 bits.
    Int { value: u64, wide: bool },
    Str(String),
    Ident(String),
    /// Keyword or punctuation.
    Sym(&'static str),
    Eof,
}

const KEYWORDS: &[&str] = &["fn", "let", "if", "else", "while", "break", "continue", "return"];

/// Longest first, so that `<=` is not read as `<` `=`.
const SYMBOLS: &[&str] = &[
    "<<", ">>", "<=", ">=", "==", "!=", "&&", "||", "+=", "-=", "*=", "/=", "%=", "+", "-", "*", "/", "%",
    "&", "|", "^", "~", "!", "<", ">", "=", "(", ")", "{", "}", ",", ";",
];

fn describe(tok: &Tok) -> String {
    match tok {
        Tok::Int { .. } => "a number".into(),
        Tok::Str(_) => "a string".into(),
        Tok::Ident(name) => format!("`{name}`"),
        Tok::Sym(s) => format!("`{s}`"),
        Tok::Eof => "end of input".into(),
    }
}

struct Lexer {
    chars: Vec<char>,
    i: usize,
    pos: Pos,
}

impl Lexer {
    fn peek(&self, ahead: usize) -> Option<char> {
        self.chars.get(self.i + ahead).copied()
    }

    fn bump(&mut self) -> Option<char> {
        let c = self.peek(0)?;
        self.i += 1;
        if c == '\n' {
            self.pos = Pos { line: self.pos.line + 1, col: 1 };
        } else {
            self.pos.col += 1;
        }
        Some(c)
    }

    fn skip_blank(&mut self) -> Result<()> {
        loop {
            match (self.peek(0), self.peek(1)) {
                (Some(c), _) if c.is_whitespace() => {
                    self.bump();
                }
                (Some('/'), Some('/')) => {
                    while !matches!(self.peek(0), None | Some('\n')) {
                        self.bump();
                    }
                }
                (Some('/'), Some('*')) => {
                    let start = self.pos;
                    self.bump();
                    self.bump();
                    loop {
                        match (self.bump(), self.peek(0)) {
                            (Some('*'), Some('/')) => break,
                            (None, _) => return err(start, "unterminated `/*` comment"),
                            _ => {}
                        }
                    }
                    self.bump();
                }
                _ => return Ok(()),
            }
        }
    }

    /// Read the body of a quoted literal up to the closing `quote`.
    fn quoted(&mut self, quote: char, start: Pos) -> Result<String> {
        self.bump();
        let mut text = String::new();
        loop {
            let pos = self.pos;
            match self.bump() {
                None | Some('\n') => return err(start, format!("unterminated {quote} literal")),
                Some(c) if c == quote => return Ok(text),
                Some('\\') => text.push(match self.bump() {
                    Some('n') => '\n',
                    Some('t') => '\t',
                    Some('r') => '\r',
                    Some('0') => '\0',
                    Some(c @ ('\\' | '\'' | '"')) => c,
                    _ => return err(pos, "unknown escape sequence"),
                }),
                Some(c) => text.push(c),
            }
        }
    }

    fn word(&mut self) -> String {
        let mut text = String::new();
        while let Some(c) = self.peek(0).filter(|c| c.is_ascii_alphanumeric() || *c == '_') {
            text.push(c);
            self.bump();
        }
        text
    }

    fn next(&mut self) -> Result<(Tok, Pos)> {
        self.skip_blank()?;
        let pos = self.pos;
        let Some(c) = self.peek(0) else {
            return Ok((Tok::Eof, pos));
        };
        let tok = if c.is_ascii_digit() {
            let text = self.word().replace('_', "");
            let hex = text.strip_prefix("0x").or_else(|| text.strip_prefix("0X"));
            let value = match hex {
                Some(digits) => u64::from_str_radix(digits, 16),
                None => text.parse(),
            };
            match value {
                Ok(value) => Tok::Int { value, wide: hex.is_some() },
                Err(_) => return err(pos, format!("invalid number `{text}`")),
            }
        } else if c.is_ascii_alphabetic() || c == '_' {
            let text = self.word();
            match KEYWORDS.iter().find(|k| **k == text) {
                Some(keyword) => Tok::Sym(keyword),
                None => Tok::Ident(text),
            }
        } else if c == '"' {
            Tok::Str(self.quoted('"', pos)?)
        } else if c == '\'' {
            let text = self.quoted('\'', pos)?;
            let mut chars = text.chars();
            match (chars.next(), chars.next()) {
                (Some(c), None) => Tok::Int { value: c as u64, wide: false },
                _ => return err(pos, "a character literal must contain exactly one character"),
            }
        } else {
            let rest = &self.chars[self.i..];
            let symbol = SYMBOLS.iter().find(|s| s.chars().zip(rest).filter(|(a, b)| a == *b).count() == s.len());
            match symbol {
                Some(symbol) => {
                    for _ in 0..symbol.len() {
                        self.bump();
                    }
                    Tok::Sym(symbol)
                }
                None => return err(pos, format!("unexpected character `{c}`")),
            }
        };
        Ok((tok, pos))
    }
}

fn lex(src: &str) -> Result<Vec<(Tok, Pos)>> {
    let mut lexer = Lexer { chars: src.chars().collect(), i: 0, pos: Pos { line: 1, col: 1 } };
    let mut toks = Vec::new();
    loop {
        let tok = lexer.next()?;
        let done = tok.0 == Tok::Eof;
        toks.push(tok);
        if done {
            return Ok(toks);
        }
    }
}

// --------------------------------------------------------------- parser --

enum Expr {
    Int(i64),
    Str(String, Pos),
    Var(String, Pos),
    Unary(&'static str, Box<Expr>),
    Binary(&'static str, Box<Expr>, Box<Expr>),
    Call(String, Vec<Expr>, Pos),
}

enum Stmt {
    Let(String, Expr, Pos),
    Assign(String, Expr, Pos),
    If(Expr, Vec<Stmt>, Vec<Stmt>),
    While(Expr, Vec<Stmt>),
    Break(Pos),
    Continue(Pos),
    Return(Option<Expr>, Pos),
    Expr(Expr),
    Block(Vec<Stmt>),
}

struct Func {
    name: String,
    params: Vec<(String, Pos)>,
    body: Vec<Stmt>,
    pos: Pos,
}

struct Program {
    main: Vec<Stmt>,
    funcs: Vec<Func>,
}

/// Binary operators from loosest to tightest binding. Unlike C, the bitwise
/// operators bind tighter than comparisons, so `a & 1 == 0` means `(a & 1) == 0`.
const BINARY: &[&[&str]] = &[
    &["||"],
    &["&&"],
    &["==", "!=", "<", "<=", ">", ">="],
    &["|"],
    &["^"],
    &["&"],
    &["<<", ">>"],
    &["+", "-"],
    &["*", "/", "%"],
];

struct Parser {
    toks: Vec<(Tok, Pos)>,
    i: usize,
    /// Current nesting, see [`MAX_DEPTH`].
    depth: usize,
    /// Binary operators seen in the current expression, see [`MAX_OPERATORS`].
    operators: usize,
}

impl Parser {
    fn peek(&self) -> &Tok {
        &self.toks[self.i].0
    }

    fn pos(&self) -> Pos {
        self.toks[self.i].1
    }

    fn advance(&mut self) -> Tok {
        let tok = self.toks[self.i].0.clone();
        if self.i + 1 < self.toks.len() {
            self.i += 1;
        }
        tok
    }

    fn at(&self, sym: &str) -> bool {
        matches!(self.peek(), Tok::Sym(s) if *s == sym)
    }

    fn eat(&mut self, sym: &str) -> bool {
        let found = self.at(sym);
        if found {
            self.advance();
        }
        found
    }

    fn expect(&mut self, sym: &str) -> Result<()> {
        if self.eat(sym) {
            Ok(())
        } else {
            err(self.pos(), format!("expected `{sym}`, found {}", describe(self.peek())))
        }
    }

    fn ident(&mut self, what: &str) -> Result<(String, Pos)> {
        let pos = self.pos();
        match self.peek() {
            Tok::Ident(_) => match self.advance() {
                Tok::Ident(name) => Ok((name, pos)),
                _ => unreachable!(),
            },
            other => err(pos, format!("expected {what}, found {}", describe(other))),
        }
    }

    /// Run `parse` one nesting level deeper.
    fn nested<T>(&mut self, parse: impl FnOnce(&mut Self) -> Result<T>) -> Result<T> {
        if self.depth >= MAX_DEPTH {
            return err(self.pos(), "code is nested too deeply");
        }
        self.depth += 1;
        let result = parse(self);
        self.depth -= 1;
        result
    }

    fn program(&mut self) -> Result<Program> {
        let mut program = Program { main: Vec::new(), funcs: Vec::new() };
        while *self.peek() != Tok::Eof {
            if self.at("fn") {
                program.funcs.push(self.function()?);
            } else {
                program.main.push(self.statement()?);
            }
        }
        Ok(program)
    }

    fn function(&mut self) -> Result<Func> {
        self.expect("fn")?;
        let (name, pos) = self.ident("a function name")?;
        self.expect("(")?;
        let mut params = Vec::new();
        while !self.eat(")") {
            if !params.is_empty() {
                self.expect(",")?;
            }
            params.push(self.ident("a parameter name")?);
        }
        Ok(Func { name, params, body: self.block()?, pos })
    }

    fn block(&mut self) -> Result<Vec<Stmt>> {
        self.nested(|p| {
            p.expect("{")?;
            let mut stmts = Vec::new();
            while !p.eat("}") {
                if *p.peek() == Tok::Eof {
                    return err(p.pos(), "expected `}`, found end of input");
                }
                stmts.push(p.statement()?);
            }
            Ok(stmts)
        })
    }

    fn statement(&mut self) -> Result<Stmt> {
        let pos = self.pos();
        if self.eat("let") {
            let (name, pos) = self.ident("a variable name")?;
            self.expect("=")?;
            let value = self.expr()?;
            self.expect(";")?;
            Ok(Stmt::Let(name, value, pos))
        } else if self.eat("if") {
            self.if_rest()
        } else if self.eat("while") {
            Ok(Stmt::While(self.expr()?, self.block()?))
        } else if self.eat("break") {
            self.expect(";")?;
            Ok(Stmt::Break(pos))
        } else if self.eat("continue") {
            self.expect(";")?;
            Ok(Stmt::Continue(pos))
        } else if self.eat("return") {
            let value = if self.at(";") { None } else { Some(self.expr()?) };
            self.expect(";")?;
            Ok(Stmt::Return(value, pos))
        } else if self.at("{") {
            Ok(Stmt::Block(self.block()?))
        } else if self.at("fn") {
            err(pos, "functions can only be defined at the top level")
        } else if let (Tok::Ident(name), Tok::Sym(op @ ("=" | "+=" | "-=" | "*=" | "/=" | "%="))) =
            (self.peek().clone(), self.toks[(self.i + 1).min(self.toks.len() - 1)].0.clone())
        {
            self.advance();
            self.advance();
            let mut value = self.expr()?;
            if op != "=" {
                // `x += e` is `x = x + e`.
                let binary = SYMBOLS.iter().find(|s| **s == &op[..1]).unwrap();
                value = Expr::Binary(binary, Box::new(Expr::Var(name.clone(), pos)), Box::new(value));
            }
            self.expect(";")?;
            Ok(Stmt::Assign(name, value, pos))
        } else {
            let value = self.expr()?;
            self.expect(";")?;
            Ok(Stmt::Expr(value))
        }
    }

    /// The part of an `if` statement after the keyword. `else if` nests in the else branch.
    fn if_rest(&mut self) -> Result<Stmt> {
        let cond = self.expr()?;
        let then = self.block()?;
        let otherwise = if !self.eat("else") {
            Vec::new()
        } else if self.eat("if") {
            vec![self.nested(Self::if_rest)?]
        } else {
            self.block()?
        };
        Ok(Stmt::If(cond, then, otherwise))
    }

    /// A complete expression (the operator budget starts afresh).
    fn expr(&mut self) -> Result<Expr> {
        self.operators = 0;
        self.binary(0)
    }

    /// Precedence climbing: parse operators that bind at least as tightly as `min_level`.
    fn binary(&mut self, min_level: usize) -> Result<Expr> {
        let mut lhs = self.unary()?;
        loop {
            let found = BINARY.iter().enumerate().skip(min_level).find_map(|(level, ops)| {
                ops.iter().find(|op| self.at(op)).map(|op| (level, *op))
            });
            let Some((level, op)) = found else {
                return Ok(lhs);
            };
            // A chain like `a + b + c + ...` builds a tree as deep as it is long.
            self.operators += 1;
            if self.operators > MAX_OPERATORS {
                return err(self.pos(), format!("expression is too long (more than {MAX_OPERATORS} operators)"));
            }
            self.advance();
            lhs = Expr::Binary(op, Box::new(lhs), Box::new(self.binary(level + 1)?));
        }
    }

    fn unary(&mut self) -> Result<Expr> {
        let pos = self.pos();
        for op in ["-", "!", "~"] {
            if self.eat(op) {
                // Fold `-literal` so that i64::MIN can be written.
                if let ("-", Tok::Int { value, wide }) = (op, self.peek().clone()) {
                    if !wide && value > 1 << 63 {
                        return err(pos, "integer literal does not fit in 64 bits");
                    }
                    self.advance();
                    return Ok(Expr::Int((value as i64).wrapping_neg()));
                }
                let operand = self.nested(Self::unary)?;
                return Ok(Expr::Unary(SYMBOLS.iter().find(|s| **s == op).unwrap(), Box::new(operand)));
            }
        }
        self.primary()
    }

    fn primary(&mut self) -> Result<Expr> {
        let pos = self.pos();
        match self.advance() {
            Tok::Int { value, wide } => {
                if !wide && value > i64::MAX as u64 {
                    return err(pos, "integer literal does not fit in 64 bits");
                }
                Ok(Expr::Int(value as i64))
            }
            Tok::Str(text) => Ok(Expr::Str(text, pos)),
            Tok::Ident(name) => {
                if !self.eat("(") {
                    return Ok(Expr::Var(name, pos));
                }
                let mut args = Vec::new();
                while !self.eat(")") {
                    if !args.is_empty() {
                        self.expect(",")?;
                    }
                    args.push(self.nested(|p| p.binary(0))?);
                }
                Ok(Expr::Call(name, args, pos))
            }
            Tok::Sym("(") => {
                let inner = self.nested(|p| p.binary(0))?;
                self.expect(")")?;
                Ok(inner)
            }
            other => err(pos, format!("expected an expression, found {}", describe(&other))),
        }
    }
}

// ------------------------------------------------------- code generator --

#[derive(Clone, Copy)]
enum Slot {
    /// Slot in the current call frame.
    Local(usize),
    /// Memory cell.
    Global(usize),
}

/// Builtins and whether they produce a value.
const BUILTINS: &[(&str, usize, bool)] =
    &[("print", 1, false), ("putc", 1, false), ("puts", 1, false), ("poke", 2, false), ("peek", 1, true)];

fn mnemonic(op: &str) -> &'static str {
    match op {
        "+" => "add",
        "-" => "sub",
        "*" => "mul",
        "/" => "div",
        "%" => "mod",
        "&" => "and",
        "|" => "or",
        "^" => "xor",
        "<<" => "shl",
        ">>" => "shr",
        "==" => "eq",
        "!=" => "ne",
        "<" => "lt",
        "<=" => "le",
        ">" => "gt",
        ">=" => "ge",
        _ => unreachable!("not a binary operator: {op}"),
    }
}

#[derive(Default)]
struct Gen {
    out: String,
    /// Function name → parameter count.
    funcs: HashMap<String, usize>,
    globals: HashMap<String, usize>,
    /// Local scopes, innermost last. Empty at the top level outside any block.
    scopes: Vec<HashMap<String, usize>>,
    next_slot: usize,
    in_func: bool,
    /// (continue label, break label) of the enclosing loops.
    loops: Vec<(String, String)>,
    labels: usize,
}

impl Gen {
    fn emit(&mut self, line: impl fmt::Display) {
        writeln!(self.out, "    {line}").unwrap();
    }

    fn new_label(&mut self) -> String {
        self.labels += 1;
        format!(".L{}", self.labels)
    }

    fn place(&mut self, label: &str) {
        writeln!(self.out, "{label}:").unwrap();
    }

    fn declare(&mut self, name: &str, pos: Pos) -> Result<Slot> {
        let Some(scope) = self.scopes.last_mut() else {
            if self.globals.contains_key(name) {
                return err(pos, format!("global `{name}` is already defined"));
            }
            let addr = GLOBAL_TOP - self.globals.len();
            self.globals.insert(name.to_string(), addr);
            return Ok(Slot::Global(addr));
        };
        if scope.contains_key(name) {
            return err(pos, format!("`{name}` is already defined in this scope"));
        }
        if self.next_slot >= MAX_LOCALS {
            return err(pos, format!("too many local variables (limit {MAX_LOCALS})"));
        }
        scope.insert(name.to_string(), self.next_slot);
        self.next_slot += 1;
        Ok(Slot::Local(self.next_slot - 1))
    }

    fn lookup(&self, name: &str, pos: Pos) -> Result<Slot> {
        let local = self.scopes.iter().rev().find_map(|scope| scope.get(name));
        match (local, self.globals.get(name)) {
            (Some(&slot), _) => Ok(Slot::Local(slot)),
            (None, Some(&addr)) => Ok(Slot::Global(addr)),
            (None, None) => err(pos, format!("undefined variable `{name}`")),
        }
    }

    fn store(&mut self, slot: Slot) {
        match slot {
            Slot::Local(n) => self.emit(format_args!("store {n}")),
            Slot::Global(addr) => self.emit(format_args!("gstore {addr}")),
        }
    }

    /// Compile statements in a new scope; its slots are reused afterwards.
    fn block(&mut self, stmts: &[Stmt]) -> Result<()> {
        let saved = self.next_slot;
        self.scopes.push(HashMap::new());
        let result = stmts.iter().try_for_each(|stmt| self.stmt(stmt));
        self.scopes.pop();
        self.next_slot = saved;
        result
    }

    fn stmt(&mut self, stmt: &Stmt) -> Result<()> {
        match stmt {
            Stmt::Let(name, value, pos) => {
                // The initializer is compiled first, so `let x = x + 1;` reads the outer `x`.
                self.expr(value)?;
                let slot = self.declare(name, *pos)?;
                self.store(slot);
            }
            Stmt::Assign(name, value, pos) => {
                let slot = self.lookup(name, *pos)?;
                self.expr(value)?;
                self.store(slot);
            }
            Stmt::If(cond, then, otherwise) => {
                let (else_label, end) = (self.new_label(), self.new_label());
                self.expr(cond)?;
                self.emit(format_args!("jz {else_label}"));
                self.block(then)?;
                if otherwise.is_empty() {
                    self.place(&else_label);
                } else {
                    self.emit(format_args!("jmp {end}"));
                    self.place(&else_label);
                    self.block(otherwise)?;
                    self.place(&end);
                }
            }
            Stmt::While(cond, body) => {
                let (start, end) = (self.new_label(), self.new_label());
                self.place(&start);
                self.expr(cond)?;
                self.emit(format_args!("jz {end}"));
                self.loops.push((start.clone(), end.clone()));
                let result = self.block(body);
                self.loops.pop();
                result?;
                self.emit(format_args!("jmp {start}"));
                self.place(&end);
            }
            Stmt::Break(pos) | Stmt::Continue(pos) => {
                let is_break = matches!(stmt, Stmt::Break(_));
                let Some((start, end)) = self.loops.last() else {
                    let keyword = if is_break { "break" } else { "continue" };
                    return err(*pos, format!("`{keyword}` outside of a loop"));
                };
                let target = if is_break { end.clone() } else { start.clone() };
                self.emit(format_args!("jmp {target}"));
            }
            Stmt::Return(value, pos) => {
                if !self.in_func {
                    return err(*pos, "`return` outside of a function");
                }
                match value {
                    Some(value) => self.expr(value)?,
                    None => self.emit("push 0"),
                }
                self.emit("ret");
            }
            Stmt::Expr(Expr::Call(name, args, pos)) => self.call(name, args, *pos, false)?,
            Stmt::Expr(value) => {
                self.expr(value)?;
                self.emit("pop");
            }
            Stmt::Block(stmts) => self.block(stmts)?,
        }
        Ok(())
    }

    /// Compile an expression; it leaves exactly one value on the stack.
    fn expr(&mut self, expr: &Expr) -> Result<()> {
        match expr {
            Expr::Int(value) => self.emit(format_args!("push {value}")),
            Expr::Str(_, pos) => return err(*pos, "a string can only be used as the argument of `puts`"),
            Expr::Var(name, pos) => match self.lookup(name, *pos)? {
                Slot::Local(n) => self.emit(format_args!("load {n}")),
                Slot::Global(addr) => self.emit(format_args!("gload {addr}")),
            },
            Expr::Unary(op, operand) => {
                self.expr(operand)?;
                match *op {
                    "-" => self.emit("neg"),
                    "~" => self.emit("not"),
                    _ => {
                        self.emit("push 0");
                        self.emit("eq");
                    }
                }
            }
            // Short-circuit: the right operand runs only if the left one does not decide the result.
            Expr::Binary(op @ ("&&" | "||"), lhs, rhs) => {
                let (decided, end) = (self.new_label(), self.new_label());
                let (jump, result) = if *op == "&&" { ("jz", 0) } else { ("jnz", 1) };
                self.expr(lhs)?;
                self.emit(format_args!("{jump} {decided}"));
                self.expr(rhs)?;
                self.emit("push 0");
                self.emit("ne");
                self.emit(format_args!("jmp {end}"));
                self.place(&decided);
                self.emit(format_args!("push {result}"));
                self.place(&end);
            }
            Expr::Binary(op, lhs, rhs) => {
                self.expr(lhs)?;
                self.expr(rhs)?;
                self.emit(mnemonic(op));
            }
            Expr::Call(name, args, pos) => self.call(name, args, *pos, true)?,
        }
        Ok(())
    }

    /// Compile a call. With `want_value` false the result (if any) is discarded.
    fn call(&mut self, name: &str, args: &[Expr], pos: Pos, want_value: bool) -> Result<()> {
        let builtin = BUILTINS.iter().find(|b| b.0 == name);
        let (arity, has_value) = match (builtin, self.funcs.get(name)) {
            (Some(&(_, arity, has_value)), _) => (arity, has_value),
            (None, Some(&arity)) => (arity, true),
            (None, None) => return err(pos, format!("undefined function `{name}`")),
        };
        if args.len() != arity {
            let plural = if arity == 1 { "" } else { "s" };
            return err(pos, format!("`{name}` takes {arity} argument{plural} but {} were given", args.len()));
        }
        if want_value && !has_value {
            return err(pos, format!("`{name}` does not return a value"));
        }

        if name == "puts" {
            let Expr::Str(text, _) = &args[0] else {
                return err(pos, "`puts` takes a string literal");
            };
            if !text.is_empty() {
                let mut quoted = String::new();
                for c in text.chars() {
                    match c {
                        '\n' => quoted.push_str("\\n"),
                        '\t' => quoted.push_str("\\t"),
                        '\r' => quoted.push_str("\\r"),
                        '\0' => quoted.push_str("\\0"),
                        '\\' | '"' => quoted.extend(['\\', c]),
                        c => quoted.push(c),
                    }
                }
                self.emit(format_args!("puts \"{quoted}\""));
            }
            return Ok(());
        }

        for arg in args {
            self.expr(arg)?;
        }
        match name {
            "print" | "putc" => self.emit(name),
            "peek" => self.emit("mload"),
            "poke" => {
                // poke(addr, value): `mstore` wants the address on top.
                self.emit("swap");
                self.emit("mstore");
            }
            _ => self.emit(format_args!("call fn_{name}")),
        }
        if has_value && !want_value {
            self.emit("pop");
        }
        Ok(())
    }

    fn function(&mut self, func: &Func) -> Result<()> {
        let params: Vec<&str> = func.params.iter().map(|(name, _)| name.as_str()).collect();
        writeln!(self.out, "\n; fn {}({})", func.name, params.join(", ")).unwrap();
        self.place(&format!("fn_{}", func.name));

        self.scopes.push(HashMap::new());
        self.next_slot = 0;
        self.in_func = true;
        let mut slots = Vec::new();
        for (name, pos) in &func.params {
            slots.push(self.declare(name, *pos)?);
        }
        // Arguments were pushed left to right, so the last one is on top.
        for slot in slots.into_iter().rev() {
            self.store(slot);
        }
        func.body.iter().try_for_each(|stmt| self.stmt(stmt))?;
        self.scopes.pop();

        // Falling off the end returns 0.
        self.emit("push 0");
        self.emit("ret");
        Ok(())
    }
}

/// Compile BVC source to BVM assembly text.
pub fn compile_to_asm(src: &str) -> Result<String> {
    let program = Parser { toks: lex(src)?, i: 0, depth: 0, operators: 0 }.program()?;

    let mut gen = Gen::default();
    for func in &program.funcs {
        if BUILTINS.iter().any(|b| b.0 == func.name) {
            return err(func.pos, format!("`{}` is a built-in function", func.name));
        }
        if gen.funcs.insert(func.name.clone(), func.params.len()).is_some() {
            return err(func.pos, format!("function `{}` is already defined", func.name));
        }
    }

    // Main program first (execution starts at offset 0), then the functions.
    // By then every global is known, so functions may use globals declared after them.
    program.main.iter().try_for_each(|stmt| gen.stmt(stmt))?;
    gen.emit("halt");
    program.funcs.iter().try_for_each(|func| gen.function(func))?;
    Ok(gen.out)
}

/// Compile BVC source to a program image.
pub fn compile(src: &str) -> Result<Vec<u8>> {
    let asm = compile_to_asm(src)?;
    crate::asm::assemble(&asm).map_err(|e| CompileError {
        line: 0,
        col: 0,
        msg: format!("internal compiler error: generated assembly was rejected ({e})"),
    })
}
