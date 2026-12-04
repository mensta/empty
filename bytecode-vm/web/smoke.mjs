// End-to-end check of the wasm build under Node: assemble and run every
// example through the wasm module and compare with the expected output.
//   ./scripts/build-wasm.sh && node web/smoke.mjs
import assert from "node:assert/strict";
import { readdirSync, readFileSync } from "node:fs";
import { createRequire } from "node:module";

const bvm = createRequire(import.meta.url)("../pkg/nodejs/bvm.js");
const example = (name) => readFileSync(new URL(`../examples/${name}.basm`, import.meta.url), "utf8");

const expected = {
  hello: "Hello, BVM!\n",
  fib: "6765\n",
  primes: "2 3 5 7 11 13 17 19 23 29 31 37 41 43 47".replaceAll(" ", "\n") + "\n",
};
for (const [name, output] of Object.entries(expected)) {
  const image = bvm.assemble(example(name));
  const result = bvm.run(image);
  assert.equal(result.error, undefined, name);
  assert.equal(result.output, output, name);
  // The disassembly must assemble back to the identical image.
  assert.deepEqual(bvm.assemble(bvm.disassemble(image)), image, name);
  console.log(`ok ${name.padEnd(8)} ${String(image.length).padStart(4)} bytes, ${result.steps} steps`);
}

const fact = bvm.runSource(example("factorial"));
assert.equal(fact.output.trim().split("\n").at(-1), "2432902008176640000"); // 20! needs real i64
console.log("ok factorial (64-bit integers survive the wasm boundary)");

const left = bvm.runSource("push 1\npush -2\nhalt");
assert.deepEqual([...left.stack], [1n, -2n]);

const trap = bvm.runSource('puts "partial"\npush 1\npush 0\ndiv\nhalt');
assert.match(trap.error, /division by zero at pc=0x/);
assert.equal(trap.output, "partial");
console.log(`ok trap     "${trap.error}"`);

const spin = bvm.runSource("l: jmp l", 1000);
assert.match(spin.error, /step limit of 1000 exceeded/);
assert.equal(spin.steps, 1000);

assert.throws(() => bvm.assemble("push 1\nfrob"), /line 2: unknown mnemonic `frob`/);
assert.throws(() => bvm.disassemble(new Uint8Array([1, 2, 3])), /bad magic/);
console.log("ok errors   (step limit, assembler and image errors surface as JS exceptions)");

// Prove the "no emscripten / no WASI" claim: the module's only imports are wasm-bindgen glue.
const mod = new WebAssembly.Module(readFileSync(new URL("../pkg/nodejs/bvm_bg.wasm", import.meta.url)));
const modules = [...new Set(WebAssembly.Module.imports(mod).map((i) => i.module))];
assert.ok(modules.every((m) => /wbg|bvm_bg/.test(m)), `unexpected import modules: ${modules}`);
console.log(`ok imports  ${WebAssembly.Module.imports(mod).length} imports, all from: ${modules.join(", ")}`);

// --- the BVC compiler through wasm -----------------------------------------
const bvc = (name) => readFileSync(new URL(`../examples/${name}.bvc`, import.meta.url), "utf8");
assert.equal(bvm.run(bvm.compile(bvc("collatz"))).output, "start: 6171\nlength: 262\n");
assert.match(bvm.compileToAsm("fn inc(n) { return n + 1; } print(inc(41));"), /call fn_inc\n\s+print\n\s+halt/);
assert.throws(() => bvm.compile("let a = 1;\nprint(b);"), /line 2, column 7: undefined variable `b`/);
// Inputs at and beyond the nesting limits must not exhaust the wasm stack.
const sum = bvm.run(bvm.compile(`print(1${" + 1".repeat(500)});`));
assert.equal(sum.output, "501\n");
assert.equal(bvm.run(bvm.compile(`print(${"(".repeat(99)}7${")".repeat(99)});`)).output, "7\n");
assert.throws(() => bvm.compile(`print(${"(".repeat(100000)}1${")".repeat(100000)});`), /nested too deeply/);
assert.throws(() => bvm.compile(`print(1${" + 1".repeat(100000)});`), /expression is too long/);
assert.throws(() => bvm.compile("{".repeat(100000)), /nested too deeply/);
console.log("ok compiler (BVC compiles and runs in wasm; errors carry positions; depth limits hold)");

// --- dist/: the bytecode-only browser distribution -------------------------
// Its runtime is a separate wasm build without the compiler and assembler; it
// must run the shipped .bvm images, and those must be exactly what the
// toolchain produces from the examples.
const dist = (path) => new URL(`../dist/${path}`, import.meta.url);
const player = await import(dist("bvm.js"));
const runtime = new WebAssembly.Module(readFileSync(dist("bvm_bg.wasm")));
player.initSync({ module: runtime });
assert.deepEqual(Object.keys(player).sort(), ["RunResult", "default", "disassemble", "initSync", "run"]);
const entryPoints = WebAssembly.Module.exports(runtime).map((e) => e.name).filter((n) => !n.startsWith("__"));
assert.ok(entryPoints.includes("run"), `wasm exports: ${entryPoints}`);
assert.ok(!entryPoints.some((n) => /assemble$|compile/i.test(n) && n !== "disassemble"), `wasm exports: ${entryPoints}`);

const sources = { collatz: "bvc", fizzbuzz: "bvc", mandelbrot: "bvc", sieve: "bvc", factorial: "basm", fib: "basm", hello: "basm", primes: "basm" };
const shipped = JSON.parse(readFileSync(dist("programs/index.json"), "utf8"));
assert.deepEqual(shipped, Object.keys(sources));
for (const name of shipped) {
  const image = new Uint8Array(readFileSync(dist(`programs/${name}.bvm`)));
  const built = sources[name] === "bvc" ? bvm.compile(bvc(name)) : bvm.assemble(example(name));
  assert.deepEqual(image, built, name);
  const result = player.run(image);
  assert.equal(result.error, undefined, name);
  assert.ok(result.output.length > 0, name);
  assert.equal(result.output, bvm.run(image).output, name);
}
assert.match(player.disassemble(readFileSync(dist("programs/fib.bvm"))), /call L_0009/);
const leaked = readdirSync(dist(".")).concat(readdirSync(dist("programs"))).filter((f) => /\.(basm|bvc)$/.test(f));
assert.deepEqual(leaked, []);
console.log(`ok dist     ${shipped.length} bytecode images run on the compiler-free runtime; no source shipped`);
