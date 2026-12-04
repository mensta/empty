#!/bin/bash
# Reproduces the full Tigress -> Emscripten -> WASM pipeline for this PoC.
# Run from the project root (tigress-wasm-poc/).
set -euo pipefail

export TIGRESS_HOME="$(pwd)/tools/tigress/4.2.1/Linux-x86_64"
export PATH="$TIGRESS_HOME:$PATH"
source /home/user/emscripten-core/emsdk/emsdk_env.sh

mkdir -p build/baseline build/virtualize build/full logs

echo "### 0. Native baseline (gcc) ###"
gcc -O2 -o build/core_native src/core.c
./build/core_native

echo "### 1. Plain Emscripten baseline (no Tigress) ###"
emcc -O2 src/core.c -o build/baseline/core.js \
  -s WASM=1 -s ASSERTIONS=1 -s ALLOW_MEMORY_GROWTH=1 \
  -s ERROR_ON_UNDEFINED_SYMBOLS=0 -s ENVIRONMENT=node
node build/baseline/core.js

echo "### 2. Tigress Virtualize only, targeting emcc/wasm ###"
tigress \
  --Compiler=emcc \
  --Environment=wasm:Linux:Emcc:0 \
  --Transform=Virtualize --VirtualizeDispatch=switch --Functions=compute_license_score \
  --Transform=CleanUp --CleanUpKinds=names \
  --out=build/obf_virtualize.c src/core.c
emcc -O2 build/obf_virtualize.c -o build/virtualize/core.js \
  -s WASM=1 -s ASSERTIONS=1 -s ALLOW_MEMORY_GROWTH=1 \
  -s AGGRESSIVE_VARIABLE_ELIMINATION=1 -s ERROR_ON_UNDEFINED_SYMBOLS=0 \
  -s ENVIRONMENT=node -fmacro-backtrace-limit=0
node build/virtualize/core.js

echo "### 3. Full pipeline: InitEntropy + InitOpaque + EncodeLiterals + EncodeArithmetic + Virtualize ###"
tigress \
  --Compiler=emcc \
  --Environment=wasm:Linux:Emcc:0 \
  --Transform=InitEntropy --Functions=compute_license_score --InitEntropyKinds=vars \
  --Transform=InitOpaque --Functions=compute_license_score --InitOpaqueStructs=list,array,env \
  --Transform=EncodeLiterals --Functions=compute_license_score \
  --Transform=EncodeArithmetic --Functions=compute_license_score \
  --Transform=Virtualize --VirtualizeDispatch=switch --Functions=compute_license_score \
  --Transform=CleanUp --CleanUpKinds=names \
  --out=build/obf_full.c src/core.c
# -fwrapv: EncodeArithmetic relies on wraparound signed overflow (Tigress warns about this)
emcc -O2 -fwrapv build/obf_full.c -o build/full/core.js \
  -s WASM=1 -s ASSERTIONS=1 -s ALLOW_MEMORY_GROWTH=1 \
  -s AGGRESSIVE_VARIABLE_ELIMINATION=1 -s ERROR_ON_UNDEFINED_SYMBOLS=0 \
  -s ENVIRONMENT=node -fmacro-backtrace-limit=0
node build/full/core.js

echo "### 4. Cross-check all three agree, several inputs ###"
for args in "" "987654 7 50" "1 1 100" "0 0 1" "-5 9 7"; do
  a=$(./build/core_native $args)
  b=$(node build/baseline/core.js $args)
  c=$(node build/virtualize/core.js $args)
  d=$(node build/full/core.js $args)
  echo "native=[$a] baseline_wasm=[$b] virtualize_wasm=[$c] full_wasm=[$d]"
  [ "$a" = "$b" ] && [ "$a" = "$c" ] && [ "$a" = "$d" ] && echo "  MATCH" || echo "  MISMATCH !!"
done

echo "### 5. Disassemble to WAT for readability comparison ###"
wasm2wat build/baseline/core.wasm -o build/baseline/core.wat
wasm2wat build/virtualize/core.wasm -o build/virtualize/core.wat
wasm2wat build/full/core.wasm -o build/full/core.wat

echo "Done. See build/*/core.wasm, build/*/core.wat, and REPORT.md"
