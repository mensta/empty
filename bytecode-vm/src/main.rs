use bvm::{assemble, compile, compile_to_asm, disassemble, Vm, MAGIC};
use std::io::Write;
use std::process::ExitCode;

const USAGE: &str = "\
bvm — a small bytecode VM

USAGE:
    bvm run <file> [--max-steps N]    run a .bvc program, .basm assembly or a compiled image
    bvm build <in> -o <out.bvm>       compile (.bvc) or assemble (anything else) to an image
    bvm emit-asm <in.bvc>             show the assembly the compiler generates
    bvm disasm <file>                 disassemble an image (or a source, after building it)
    bvm ops                           list the instruction set
";

fn is_bvc(path: &str) -> bool {
    path.ends_with(".bvc")
}

/// Load a file as a program image, compiling or assembling it first if it is source text.
fn load(path: &str) -> Result<Vec<u8>, String> {
    let bytes = std::fs::read(path).map_err(|e| format!("{path}: {e}"))?;
    if bytes.starts_with(&MAGIC) {
        return Ok(bytes);
    }
    let src = String::from_utf8(bytes).map_err(|_| format!("{path}: neither a BVM image nor UTF-8 source"))?;
    if is_bvc(path) {
        compile(&src).map_err(|e| format!("{path}: {e}"))
    } else {
        assemble(&src).map_err(|e| format!("{path}: {e}"))
    }
}

fn real_main() -> Result<(), String> {
    let args: Vec<String> = std::env::args().skip(1).collect();
    let args: Vec<&str> = args.iter().map(String::as_str).collect();
    match args.as_slice() {
        ["run", file, rest @ ..] => {
            let image = load(file)?;
            let mut vm = Vm::new(&image).map_err(|e| e.to_string())?;
            match rest {
                [] => {}
                ["--max-steps", n] => {
                    vm = vm.with_max_steps(n.parse().map_err(|_| format!("invalid step count `{n}`"))?)
                }
                _ => return Err(USAGE.into()),
            }
            let stdout = std::io::stdout();
            let mut out = std::io::BufWriter::new(stdout.lock());
            let result = vm.run(&mut out);
            out.flush().map_err(|e| e.to_string())?;
            result.map_err(|e| format!("trap: {e}"))
        }
        ["build" | "asm", input, "-o", output] | ["build" | "asm", "-o", output, input] => {
            let image = load(input)?;
            std::fs::write(output, &image).map_err(|e| format!("{output}: {e}"))?;
            eprintln!("{output}: {} bytes", image.len());
            Ok(())
        }
        ["emit-asm", file] if is_bvc(file) => {
            let src = std::fs::read_to_string(file).map_err(|e| format!("{file}: {e}"))?;
            print!("{}", compile_to_asm(&src).map_err(|e| format!("{file}: {e}"))?);
            Ok(())
        }
        ["disasm", file] => {
            print!("{}", disassemble(&load(file)?)?);
            Ok(())
        }
        ["ops"] => {
            for op in bvm::Op::ALL {
                println!("0x{:02x}  {:<7} {}", *op as u8, op.mnemonic(), op.doc());
            }
            Ok(())
        }
        _ => Err(USAGE.into()),
    }
}

fn main() -> ExitCode {
    match real_main() {
        Ok(()) => ExitCode::SUCCESS,
        Err(msg) => {
            eprintln!("{}", msg.trim_end());
            ExitCode::FAILURE
        }
    }
}
