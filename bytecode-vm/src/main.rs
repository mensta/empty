use bvm::{assemble, disassemble, Vm, MAGIC};
use std::io::Write;
use std::process::ExitCode;

const USAGE: &str = "\
bvm — a small bytecode VM

USAGE:
    bvm run <file> [--max-steps N]   run a .basm source or a compiled image
    bvm asm <in.basm> -o <out.bvm>   assemble to a binary image
    bvm disasm <file>                disassemble an image (or a source, after assembling)
    bvm ops                          list the instruction set
";

/// Load a file as a program image, assembling it first if it is source text.
fn load(path: &str) -> Result<Vec<u8>, String> {
    let bytes = std::fs::read(path).map_err(|e| format!("{path}: {e}"))?;
    if bytes.starts_with(&MAGIC) {
        return Ok(bytes);
    }
    let src = String::from_utf8(bytes).map_err(|_| format!("{path}: neither a BVM image nor UTF-8 source"))?;
    assemble(&src).map_err(|e| format!("{path}: {e}"))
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
        ["asm", input, "-o", output] | ["asm", "-o", output, input] => {
            let src = std::fs::read_to_string(input).map_err(|e| format!("{input}: {e}"))?;
            let image = assemble(&src).map_err(|e| format!("{input}: {e}"))?;
            std::fs::write(output, &image).map_err(|e| format!("{output}: {e}"))?;
            eprintln!("{output}: {} bytes", image.len());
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
