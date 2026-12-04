use bvm::{assemble, disassemble, Op, Vm, VmErrorKind};

fn run(src: &str) -> (Result<(), bvm::VmError>, String, Vec<i64>) {
    let image = assemble(src).expect("assembles");
    let mut vm = Vm::new(&image).unwrap().with_max_steps(1_000_000);
    let mut out = Vec::new();
    let res = vm.run(&mut out);
    (res, String::from_utf8(out).unwrap(), vm.stack().to_vec())
}

fn stack(src: &str) -> Vec<i64> {
    let (res, _, stack) = run(src);
    res.expect("runs");
    stack
}

fn trap(src: &str) -> VmErrorKind {
    run(src).0.expect_err("should trap").kind
}

fn example(name: &str) -> String {
    let path = format!("{}/examples/{name}.basm", env!("CARGO_MANIFEST_DIR"));
    let (res, out, _) = run(&std::fs::read_to_string(path).unwrap());
    res.expect("runs");
    out
}

#[test]
fn arithmetic() {
    assert_eq!(stack("push 7\npush 3\nsub\nhalt"), [4]);
    assert_eq!(stack("push -7\npush 2\ndiv\nhalt"), [-3]);
    assert_eq!(stack("push -7\npush 2\nmod\nhalt"), [-1]);
    assert_eq!(stack("push 6\npush 7\nmul\nneg\nhalt"), [-42]);
    // wrapping, including the i64::MIN / -1 corner
    assert_eq!(stack("push 0x7fffffffffffffff\npush 1\nadd\nhalt"), [i64::MIN]);
    assert_eq!(stack("push -9223372036854775808\npush -1\ndiv\nhalt"), [i64::MIN]);
}

#[test]
fn bitwise_and_compare() {
    assert_eq!(stack("push 0xf0\npush 0x3c\nand\nhalt"), [0x30]);
    assert_eq!(stack("push 0\nnot\nhalt"), [-1]);
    assert_eq!(stack("push 1\npush 10\nshl\nhalt"), [1024]);
    assert_eq!(stack("push -8\npush 1\nshr\nhalt"), [-4]);
    assert_eq!(stack("push 1\npush 2\nlt\npush 2\npush 2\nge\npush 3\npush 2\neq\nhalt"), [1, 1, 0]);
}

#[test]
fn stack_ops() {
    assert_eq!(stack("push 1\npush 2\nswap\nover\ndup\npop\nhalt"), [2, 1, 2]);
}

#[test]
fn locals_are_per_frame() {
    let src = "
        push 11
        store 0
        call f
        load 0      ; still 11 after the call
        halt
    f:  push 99
        store 0
        ret";
    assert_eq!(stack(src), [11]);
}

#[test]
fn memory() {
    assert_eq!(stack("push 5\ngstore 300\npush 300\nmload\ngload 301\nhalt"), [5, 0]);
    assert_eq!(trap("push 70000\nmload\nhalt"), VmErrorKind::MemoryOutOfBounds(70000));
    assert_eq!(trap("push 1\npush -1\nmstore\nhalt"), VmErrorKind::MemoryOutOfBounds(-1));
}

#[test]
fn traps() {
    assert_eq!(trap("add\nhalt"), VmErrorKind::StackUnderflow);
    assert_eq!(trap("push 1\npush 0\ndiv\nhalt"), VmErrorKind::DivisionByZero);
    assert_eq!(trap("ret"), VmErrorKind::CallStackUnderflow);
    assert_eq!(trap("push 1"), VmErrorKind::PcOutOfBounds);
    assert_eq!(trap("l: jmp l"), VmErrorKind::StepLimit(1_000_000));
    assert_eq!(trap("f: call f"), VmErrorKind::CallStackOverflow);
    assert_eq!(trap("l: push 1\njmp l"), VmErrorKind::StackOverflow);
    assert_eq!(trap("push 0xd800\nputc\nhalt"), VmErrorKind::InvalidChar(0xd800));

    let err = run("nop\npush 1\npush 0\nmod\nhalt").0.unwrap_err();
    assert_eq!(err.pc, 5, "trap reports the faulting instruction");
}

#[test]
fn malformed_images() {
    assert_eq!(Vm::new(b"nope").err().unwrap().kind, VmErrorKind::BadMagic);

    let mut image = bvm::MAGIC.to_vec();
    image.push(0xff);
    let mut out = Vec::new();
    assert_eq!(Vm::new(&image).unwrap().run(&mut out).unwrap_err().kind, VmErrorKind::BadOpcode(0xff));

    let mut image = bvm::MAGIC.to_vec();
    image.extend([Op::Push as u8, 1, 2]);
    assert_eq!(
        Vm::new(&image).unwrap().run(&mut out).unwrap_err().kind,
        VmErrorKind::TruncatedOperand("push")
    );
}

#[test]
fn output() {
    assert_eq!(run("push -42\nprint\npush 'A'\nputc\npush 0x3042\nputc\nhalt").1, "-42\nAあ");
    assert_eq!(run("puts \"a;b\\n\" ; comment\nhalt").1, "a;b\n");
}

#[test]
fn assembler_encoding() {
    let image = assemble("push 1\npush 200\nhalt").unwrap();
    assert_eq!(&image[..4], b"BVM\x01");
    assert_eq!(image[4..6], [Op::Push8 as u8, 1]);
    assert_eq!(image[6], Op::Push as u8);
    assert_eq!(image[7..15], 200i64.to_le_bytes());
    assert_eq!(image.len(), 16);
    // forward reference, case-insensitive mnemonics, label on its own line
    assert_eq!(stack("JMP end\npush 1\nend:\nHALT"), []);
}

#[test]
fn assembler_errors() {
    let e = |src: &str| assemble(src).unwrap_err();
    assert_eq!(e("push 1\nfrob").line, 2);
    assert!(e("jmp nowhere").msg.contains("undefined label"));
    assert!(e("a:\na:").msg.contains("duplicate label"));
    assert!(e("push").msg.contains("needs an operand"));
    assert!(e("add 1").msg.contains("takes no operand"));
    assert!(e("load 256").msg.contains("out of range"));
    assert!(e("push 99999999999999999999999").msg.contains("64 bits"));
    assert!(e("push 'ab'").msg.contains("exactly one"));
}

#[test]
fn disassembly_round_trips() {
    for name in ["hello", "fib", "factorial", "primes"] {
        let path = format!("{}/examples/{name}.basm", env!("CARGO_MANIFEST_DIR"));
        let image = assemble(&std::fs::read_to_string(path).unwrap()).unwrap();
        let text = disassemble(&image).unwrap();
        assert_eq!(assemble(&text).unwrap(), image, "{name}:\n{text}");
    }
    assert!(disassemble(b"BVM\x01\xee").is_err());
}

#[test]
fn every_opcode_round_trips_through_its_byte_and_mnemonic() {
    for &op in Op::ALL {
        assert_eq!(Op::from_byte(op as u8), Some(op));
        assert_eq!(Op::from_mnemonic(op.mnemonic()), Some(op));
    }
}

#[test]
fn examples() {
    assert_eq!(example("hello"), "Hello, BVM!\n");
    assert_eq!(example("fib"), "6765\n");
    let fact = example("factorial");
    assert_eq!(fact.lines().count(), 20);
    assert_eq!(fact.lines().last(), Some("2432902008176640000"));
    assert_eq!(
        example("primes").split_whitespace().collect::<Vec<_>>().join(" "),
        "2 3 5 7 11 13 17 19 23 29 31 37 41 43 47"
    );
}
