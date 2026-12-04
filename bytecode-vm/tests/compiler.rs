use bvm::{compile, compile_to_asm, Vm, VmErrorKind};

fn run(src: &str) -> String {
    let image = compile(src).unwrap_or_else(|e| panic!("compile error: {e}\n{src}"));
    let mut vm = Vm::new(&image).unwrap().with_max_steps(50_000_000);
    let mut out = Vec::new();
    vm.run(&mut out).unwrap_or_else(|e| panic!("trap: {e}\n{src}"));
    assert_eq!(vm.stack(), [] as [i64; 0], "statements must leave the stack empty\n{src}");
    String::from_utf8(out).unwrap()
}

/// Output of `print(expr);` as a number.
fn eval(expr: &str) -> i64 {
    run(&format!("print({expr});")).trim().parse().unwrap()
}

fn error(src: &str) -> String {
    compile(src).expect_err("should not compile").to_string()
}

fn example(name: &str) -> String {
    let path = format!("{}/examples/{name}.bvc", env!("CARGO_MANIFEST_DIR"));
    run(&std::fs::read_to_string(path).unwrap())
}

#[test]
fn arithmetic_and_precedence() {
    assert_eq!(eval("1 + 2 * 3"), 7);
    assert_eq!(eval("(1 + 2) * 3"), 9);
    assert_eq!(eval("10 - 4 - 3"), 3, "left associative");
    assert_eq!(eval("-7 / 2"), -3);
    assert_eq!(eval("-7 % 2"), -1);
    assert_eq!(eval("- (2 + 3)"), -5);
    assert_eq!(eval("2 - -3"), 5);
    assert_eq!(eval("1 << 4 | 1"), 17);
    assert_eq!(eval("6 & 3 ^ 1"), 3, "& binds tighter than ^");
    assert_eq!(eval("~0"), -1);
    assert_eq!(eval("0xff"), 255);
    assert_eq!(eval("1_000_000"), 1_000_000);
    assert_eq!(eval("'A' + 1"), 66);
    assert_eq!(eval("'\\n'"), 10);
}

#[test]
fn comparison_and_logic() {
    assert_eq!(eval("1 < 2"), 1);
    assert_eq!(eval("2 <= 1"), 0);
    assert_eq!(eval("3 == 3"), 1);
    assert_eq!(eval("3 != 3"), 0);
    assert_eq!(eval("6 & 1 == 0"), 1, "bitwise binds tighter than comparison");
    assert_eq!(eval("1 + 1 == 2 && 2 * 2 == 4"), 1);
    assert_eq!(eval("!5"), 0);
    assert_eq!(eval("!0"), 1);
    assert_eq!(eval("5 && 7"), 1, "logical results are normalized to 0/1");
    assert_eq!(eval("0 || 9"), 1);
    assert_eq!(eval("0 || 0"), 0);
}

#[test]
fn logic_short_circuits() {
    let src = "
        fn loud(v) { print(v); return v; }
        print(loud(0) && loud(7));
        print(loud(1) || loud(8));
        print(loud(1) && loud(0));";
    assert_eq!(run(src), "0\n0\n1\n1\n1\n0\n0\n");
}

#[test]
fn integer_limits() {
    assert_eq!(eval("9223372036854775807"), i64::MAX);
    assert_eq!(eval("-9223372036854775808"), i64::MIN);
    assert_eq!(eval("0xffffffffffffffff"), -1);
    assert_eq!(eval("9223372036854775807 + 1"), i64::MIN, "arithmetic wraps");
    assert!(error("print(9223372036854775808);").contains("does not fit in 64 bits"));
    assert!(error("print(-9223372036854775809);").contains("does not fit in 64 bits"));
    assert!(error("print(99999999999999999999);").contains("invalid number"));
}

#[test]
fn variables_and_scopes() {
    let src = "
        let x = 1;
        {
            let x = x + 10;     // shadows; the initializer still sees the outer x
            print(x);
            x = x * 2;
            print(x);
        }
        print(x);
        x += 4; x -= 1; x *= 6; x /= 4; x %= 4;
        print(x);";
    assert_eq!(run(src), "11\n22\n1\n2\n");
}

#[test]
fn block_slots_are_reused_without_leaking_values() {
    // `b` reuses the slot `a` had; `let` always initializes, so no stale value shows.
    assert_eq!(run("{ let a = 7; print(a); } { let b = 0; print(b); }"), "7\n0\n");
}

#[test]
fn control_flow() {
    let classify = |n: i64| {
        run(&format!(
            "let n = {n};
             if n < 0 {{ puts(\"neg\"); }} else if n == 0 {{ puts(\"zero\"); }} else {{ puts(\"pos\"); }}"
        ))
    };
    assert_eq!((classify(-3), classify(0), classify(8)), ("neg".into(), "zero".into(), "pos".into()));
    assert_eq!(run("if (1) { print(1); } if (0) { print(2); }"), "1\n", "parentheses are optional");

    let src = "
        let i = 0;
        while 1 {
            i += 1;
            if i == 2 { continue; }
            if i > 4 { break; }
            print(i);
        }";
    assert_eq!(run(src), "1\n3\n4\n");

    let nested = "
        let i = 0;
        while i < 3 {
            let j = 0;
            while 1 { if j == i { break; } j += 1; }
            print(j);
            i += 1;
        }";
    assert_eq!(run(nested), "0\n1\n2\n", "break leaves only the inner loop");
}

#[test]
fn functions() {
    let src = "
        print(fib(20));                      // used before its definition
        fn fib(n) { if n < 2 { return n; } return fib(n - 1) + fib(n - 2); }
        fn sub(a, b) { return a - b; }
        fn nothing() { }
        fn early(n) { while 1 { if n > 3 { return n; } n += 1; } }
        fn is_even(n) { if n == 0 { return 1; } return is_odd(n - 1); }
        fn is_odd(n) { if n == 0 { return 0; } return is_even(n - 1); }
        print(sub(10, 3));
        print(nothing());
        print(early(0));
        print(is_even(10) * 10 + is_odd(7));
        sub(1, 2);                           // result discarded";
    assert_eq!(run(src), "6765\n7\n0\n4\n11\n");
}

#[test]
fn locals_are_per_call() {
    let src = "
        fn depth(n) {
            let mine = n * 10;
            if n > 0 { depth(n - 1); }
            return mine;        // not clobbered by the recursive call
        }
        print(depth(3));";
    assert_eq!(run(src), "30\n");
}

#[test]
fn globals() {
    let src = "
        fn bump() { counter += step; return counter; }
        let counter = 100;
        let step = 5;           // declared after the function that uses it
        bump();
        print(bump());
        fn shadow(counter) { counter = 1; return counter; }
        print(shadow(9));
        print(counter);";
    assert_eq!(run(src), "110\n1\n110\n");
}

#[test]
fn memory_and_output_builtins() {
    assert_eq!(run("poke(10, 42); poke(11, peek(10) + 1); print(peek(11)); print(peek(12)); peek(0);"), "43\n0\n");
    // Globals live at the top of memory and do not collide with low addresses.
    assert_eq!(run("let g = 5; poke(0, 9); print(g); print(peek(65535));"), "5\n5\n");
    assert_eq!(run("puts(\"a;b \\\"q\\\" \\\\ é\\n\"); putc('x'); putc(0x3042); puts(\"\");"), "a;b \"q\" \\ é\nxあ");
}

#[test]
fn runtime_traps_still_apply() {
    let image = compile("let zero = 0; print(1 / zero);").unwrap();
    let mut out = Vec::new();
    assert_eq!(Vm::new(&image).unwrap().run(&mut out).unwrap_err().kind, VmErrorKind::DivisionByZero);
}

#[test]
fn comments() {
    assert_eq!(run("// line\nprint(1); /* block\n spanning */ print(2); // end"), "1\n2\n");
    assert!(error("/* never closed").contains("unterminated `/*` comment"));
}

#[test]
fn errors_carry_positions() {
    let e = compile("let a = 1;\nlet b = a +;\n").unwrap_err();
    assert_eq!((e.line, e.col), (2, 12));
    assert_eq!(e.to_string(), "line 2, column 12: expected an expression, found `;`");
    assert_eq!(error("print(1)"), "line 1, column 9: expected `;`, found end of input");
    assert_eq!(error("\n  print(y);"), "line 2, column 9: undefined variable `y`");
}

#[test]
fn semantic_errors() {
    assert!(error("x = 1;").contains("undefined variable `x`"));
    assert!(error("f();").contains("undefined function `f`"));
    assert!(error("fn f(a) { } f(1, 2);").contains("`f` takes 1 argument but 2 were given"));
    assert!(error("fn f() { } fn f() { }").contains("function `f` is already defined"));
    assert!(error("fn print(x) { }").contains("built-in function"));
    assert!(error("fn f(a, a) { }").contains("`a` is already defined"));
    assert!(error("fn f(a) { let a = 1; }").contains("`a` is already defined"));
    assert!(error("let g = 1; let g = 2;").contains("global `g` is already defined"));
    assert!(error("return 1;").contains("`return` outside of a function"));
    assert!(error("break;").contains("`break` outside of a loop"));
    assert!(error("fn f() { continue; }").contains("`continue` outside of a loop"));
    assert!(error("let x = print(1);").contains("`print` does not return a value"));
    assert!(error("puts(1);").contains("`puts` takes a string literal"));
    assert!(error("let s = \"hi\";").contains("string can only be used"));
    assert!(error("if 1 { fn f() { } }").contains("only be defined at the top level"));
    assert!(error("let if = 1;").contains("expected a variable name, found `if`"));
    assert!(error("print(1 $ 2);").contains("unexpected character `$`"));
    assert!(error("puts(\"open);").contains("unterminated"));
    assert!(error("{ print(1);").contains("expected `}`"));
    // A local declared in a block is gone after it.
    assert!(error("{ let t = 1; } print(t);").contains("undefined variable `t`"));
    // Top-level block locals belong to the main frame, so functions cannot see them.
    assert!(error("{ let t = 1; f(); } fn f() { return t; }").contains("undefined variable `t`"));
}

#[test]
fn limits_are_errors_not_crashes() {
    let deep_parens = format!("print({}1{});", "(".repeat(5000), ")".repeat(5000));
    assert!(error(&deep_parens).contains("nested too deeply"));
    let long_chain = format!("print(1{});", " + 1".repeat(5000));
    assert!(error(&long_chain).contains("expression is too long"));
    let unary_chain = format!("print({}1);", "!".repeat(5000));
    assert!(error(&unary_chain).contains("nested too deeply"));
    let call_chain = format!("fn f(a) {{ }} print({}1{});", "f(".repeat(5000), ")".repeat(5000));
    assert!(error(&call_chain).contains("nested too deeply"));
    // Right at the limits everything still compiles and runs (also exercises the
    // recursive code generator at its deepest).
    assert_eq!(eval(&format!("1{}", " + 1".repeat(500))), 501);
    assert_eq!(eval(&format!("{}7{}", "(".repeat(99), ")".repeat(99))), 7);
    assert_eq!(eval(&format!("{}{}5{}", "(".repeat(50), "1 + 1 * ".repeat(240), ")".repeat(50))), 245);
    let deep_blocks = format!("{}{}", "{".repeat(5000), "}".repeat(5000));
    assert!(error(&deep_blocks).contains("nested too deeply"));
    let else_chain = format!("if 0 {{ }}{}", " else if 0 { }".repeat(5000));
    assert!(error(&else_chain).contains("nested too deeply"));

    let many_locals: String = (0..257).map(|i| format!("let v{i} = {i};")).collect();
    assert!(error(&format!("fn f() {{ {many_locals} }}")).contains("too many local variables"));
    // 256 locals and plenty of globals are fine.
    let locals: String = (0..256).map(|i| format!("let v{i} = {i};")).collect();
    assert_eq!(run(&format!("fn f() {{ {locals} return v255; }} print(f());")), "255\n");
    let globals: String = (0..1000).map(|i| format!("let g{i} = {i};")).collect();
    assert_eq!(run(&format!("{globals} print(g999);")), "999\n");
}

#[test]
fn generated_assembly_is_readable() {
    let asm = compile_to_asm("fn inc(n) { return n + 1; }\nprint(inc(41));").unwrap();
    let lines: Vec<&str> = asm.lines().map(str::trim).filter(|l| !l.is_empty()).collect();
    assert_eq!(
        lines,
        ["push 41", "call fn_inc", "print", "halt", "; fn inc(n)", "fn_inc:", "store 0", "load 0", "push 1", "add", "ret", "push 0", "ret"]
    );
}

#[test]
fn examples() {
    let fizz = example("fizzbuzz");
    let lines: Vec<&str> = fizz.lines().collect();
    assert_eq!(lines.len(), 30);
    assert_eq!(lines[..5], ["1", "2", "Fizz", "4", "Buzz"]);
    assert_eq!(lines[14], "FizzBuzz");

    assert_eq!(example("collatz"), "start: 6171\nlength: 262\n");

    let sieve = example("sieve");
    assert!(sieve.starts_with("2\n3\n5\n7\n11\n"));
    assert!(sieve.ends_with("97\nprimes below 100: 25\n"));

    let mandelbrot = example("mandelbrot");
    let rows: Vec<&str> = mandelbrot.lines().collect();
    assert_eq!(rows.len(), 24);
    assert!(rows.iter().all(|row| row.chars().count() == 72));
    assert!(rows[11].contains("########"), "the set's interior is filled:\n{mandelbrot}");
    assert!(!rows[0].contains('#') && rows[0].starts_with("        "), "the edges are outside the set:\n{mandelbrot}");
    assert!((0..12).all(|i| rows[i] == rows[23 - i]), "symmetric about the real axis:\n{mandelbrot}");
}
