#!/usr/bin/env bash
# Build the VM for wasm32-unknown-unknown (no emscripten), generate JS glue
# with wasm-bindgen, and shrink the result with wasm-opt.
#
#   pkg/nodejs/  full build (compiler + assembler + VM) as a Node module, used by web/smoke.mjs
#   dist/        bytecode-only distribution for browsers: a runtime built WITHOUT
#                the compiler and assembler, plus the examples prebuilt to .bvm images.
#                No source code is shipped; serve this directory as-is.
#
# Needs: rustup target add wasm32-unknown-unknown
#        cargo install wasm-bindgen-cli --version 0.2.130   (must match Cargo.toml)
#        wasm-opt from binaryen (optional; skipped with a warning if missing)
set -euo pipefail
cd "$(dirname "$0")/.."

TARGET=wasm32-unknown-unknown
RAW=target/$TARGET/release/bvm.wasm

optimize() {
    if command -v wasm-opt >/dev/null; then
        # Feature flags mirror what current rustc enables by default for this target.
        wasm-opt -Os --strip-debug --strip-producers \
            --enable-bulk-memory --enable-bulk-memory-opt --enable-nontrapping-float-to-int \
            --enable-sign-ext --enable-mutable-globals --enable-multivalue \
            --enable-reference-types \
            "$1" -o "$1"
    else
        echo "warning: wasm-opt not found, leaving $1 unoptimized" >&2
    fi
}

# dist/ is emptied rather than removed so a server already serving it keeps working.
rm -rf pkg
mkdir -p dist
find dist -mindepth 1 -delete

# Full build for Node.
cargo build --lib --release --target $TARGET
wasm-bindgen "$RAW" --target nodejs --out-dir pkg/nodejs
optimize pkg/nodejs/bvm_bg.wasm

# Runtime-only build for the browser distribution.
cargo build --lib --release --target $TARGET --no-default-features
wasm-bindgen "$RAW" --target web --no-typescript --out-dir dist
optimize dist/bvm_bg.wasm
cp web/index.html dist/

# Build the examples (BVC programs and hand-written assembly) with the native
# CLI; only the resulting images are distributed.
cargo build --release --bin bvm
mkdir dist/programs
names=()
for src in examples/*.bvc examples/*.basm; do
    name=$(basename "${src%.*}")
    target/release/bvm build "$src" -o "dist/programs/$name.bvm"
    names+=("\"$name\"")
done
(IFS=,; echo "[${names[*]}]") > dist/programs/index.json

echo
printf '%-34s %8s bytes\n' "pkg/nodejs/bvm_bg.wasm (full)" "$(wc -c < pkg/nodejs/bvm_bg.wasm)"
printf '%-34s %8s bytes\n' "dist/bvm_bg.wasm (runtime only)" "$(wc -c < dist/bvm_bg.wasm)"
