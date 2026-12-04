//! JavaScript bindings (wasm32-unknown-unknown + wasm-bindgen; no emscripten).

use crate::vm::{Vm, DEFAULT_MAX_STEPS};
use wasm_bindgen::prelude::*;

/// Outcome of a run. `error` is set when the program trapped; `output`
/// holds whatever was written before that.
#[wasm_bindgen(getter_with_clone)]
pub struct RunResult {
    pub output: String,
    pub error: Option<String>,
    pub steps: f64,
    /// Operand stack at exit, bottom first (BigInt64Array on the JS side).
    pub stack: Vec<i64>,
}

/// Assemble source text into a program image.
#[cfg(feature = "assembler")]
#[wasm_bindgen]
pub fn assemble(source: &str) -> Result<Vec<u8>, JsError> {
    crate::asm::assemble(source).map_err(|e| JsError::new(&e.to_string()))
}

/// Disassemble a program image.
#[wasm_bindgen]
pub fn disassemble(image: &[u8]) -> Result<String, JsError> {
    crate::disasm::disassemble(image).map_err(|e| JsError::new(&e))
}

/// Run a program image. `max_steps` defaults to 100 million instructions.
#[wasm_bindgen]
pub fn run(image: &[u8], max_steps: Option<f64>) -> RunResult {
    let mut out = Vec::new();
    let max_steps = max_steps.map_or(DEFAULT_MAX_STEPS, |n| n as u64);
    let (error, steps, stack) = match Vm::new(image) {
        Ok(vm) => {
            let mut vm = vm.with_max_steps(max_steps);
            let error = vm.run(&mut out).err().map(|e| e.to_string());
            (error, vm.steps(), vm.stack().to_vec())
        }
        Err(e) => (Some(e.to_string()), 0, Vec::new()),
    };
    RunResult {
        output: String::from_utf8_lossy(&out).into_owned(),
        error,
        steps: steps as f64,
        stack,
    }
}

/// Assemble and run in one call.
#[cfg(feature = "assembler")]
#[wasm_bindgen(js_name = runSource)]
pub fn run_source(source: &str, max_steps: Option<f64>) -> Result<RunResult, JsError> {
    Ok(run(&assemble(source)?, max_steps))
}

/// Compile BVC source (the C-like language) into a program image.
#[cfg(feature = "compiler")]
#[wasm_bindgen]
pub fn compile(source: &str) -> Result<Vec<u8>, JsError> {
    crate::compiler::compile(source).map_err(|e| JsError::new(&e.to_string()))
}

/// Compile BVC source and return the generated assembly text.
#[cfg(feature = "compiler")]
#[wasm_bindgen(js_name = compileToAsm)]
pub fn compile_to_asm(source: &str) -> Result<String, JsError> {
    crate::compiler::compile_to_asm(source).map_err(|e| JsError::new(&e.to_string()))
}
