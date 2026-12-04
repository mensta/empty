#!/usr/bin/env bash
# Build the VM for wasm32-unknown-unknown (no emscripten), generate JS glue
# with wasm-bindgen, and shrink the result with wasm-opt.
#
# Needs: rustup target add wasm32-unknown-unknown
#        cargo install wasm-bindgen-cli --version 0.2.130   (must match Cargo.toml)
#        wasm-opt from binaryen (optional; skipped with a warning if missing)
set -euo pipefail
cd "$(dirname "$0")/.."

TARGET=wasm32-unknown-unknown
RAW=target/$TARGET/release/bvm.wasm

cargo build --lib --release --target $TARGET

for flavor in nodejs web; do
    out=pkg/$flavor
    rm -rf "$out"
    wasm-bindgen "$RAW" --target $flavor --out-dir "$out"
    if command -v wasm-opt >/dev/null; then
        # Feature flags mirror what current rustc enables by default for this target.
        wasm-opt -Os --strip-debug --strip-producers \
            --enable-bulk-memory --enable-bulk-memory-opt --enable-nontrapping-float-to-int \
            --enable-sign-ext --enable-mutable-globals --enable-multivalue \
            --enable-reference-types \
            "$out/bvm_bg.wasm" -o "$out/bvm_bg.wasm"
    else
        echo "warning: wasm-opt not found, leaving $out/bvm_bg.wasm unoptimized" >&2
    fi
done

printf '%-28s %8s bytes\n' "rustc output" "$(wc -c < "$RAW")"
for flavor in nodejs web; do
    printf '%-28s %8s bytes\n' "pkg/$flavor/bvm_bg.wasm" "$(wc -c < pkg/$flavor/bvm_bg.wasm)"
done
