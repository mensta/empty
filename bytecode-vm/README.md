# BVM — 独自命令セットのバイトコードVM (Rust)

スタックマシン型の小さなバイトコードVMです。命令セット・バイナリ形式・アセンブラ・逆アセンブラ・インタプリタをすべて自前で実装しています。

- VM本体は**依存クレートなし**。ネイティブCLIとしても、`wasm32-unknown-unknown` のWebAssemblyとしても同じコードが動きます。
- wasm版は **emscripten も WASI も使いません**。JSとの橋渡しは wasm-bindgen のみで、`.wasm` のimportは wasm-bindgen のグルー3関数だけです(`web/smoke.mjs` が検証します)。

## 使い方

```bash
cargo test                                   # 13テスト
cargo run --release -- run examples/fib.basm # => 6765
cargo run --release -- asm examples/hello.basm -o hello.bvm
cargo run --release -- disasm hello.bvm
cargo run --release -- ops                   # 命令一覧
```

### WebAssembly

```bash
rustup target add wasm32-unknown-unknown
cargo install wasm-bindgen-cli --version 0.2.130 --locked   # Cargo.toml の wasm-bindgen と同じ版
npm install -g binaryen                                     # wasm-opt (無ければスキップされます)

./scripts/build-wasm.sh      # pkg/nodejs と dist を生成
node web/smoke.mjs           # Node 上でのE2Eチェック
python3 -m http.server 8000 --directory dist   # → http://localhost:8000/ がブラウザ用プレイヤー
```

ビルドは2種類のwasmを作ります。

| 出力 | 中身 | 用途 |
| --- | --- | --- |
| `pkg/nodejs/` | アセンブラ + VM(約72KB) | Node モジュール。`web/smoke.mjs` が使う |
| `dist/` | **VMのみ**のランタイム(約50KB)+ 事前アセンブル済みの `programs/*.bvm` | ブラウザ向けの配布物 |

#### バイトコードのみの配布 (`dist/`)

`dist/` はそのまま静的配信できる自己完結のディレクトリで、**アセンブリのソースを一切含みません**。

- サンプルはビルド時にネイティブCLI(`bvm asm`)で `.bvm` イメージ(38〜75バイト)に変換され、それだけが配布されます。
- ランタイムは `--no-default-features`(`assembler` フィーチャー無効)でビルドした別のwasmで、アセンブラのコード自体が入っていません。エクスポートは `run` と `disassemble` だけです。
- ページ(`web/index.html` → `dist/index.html`)は `.bvm` を取得して16進ダンプを表示し、wasm内のインタプリタで実行します。手元の `.bvm` ファイルを開いて実行することもできます。
- 「Disassemble」の表示は配布されたバイトコードから逆生成したもので、元のラベル名やコメントは含まれません。

JS API(`pkg/nodejs/bvm.d.ts`):

| 関数 | 内容 |
| --- | --- |
| `assemble(source)` | ソース → イメージ (`Uint8Array`)。構文エラーは例外。`dist/` のランタイムには無い |
| `disassemble(image)` | イメージ → 再アセンブル可能なテキスト |
| `run(image, maxSteps?)` | 実行。`{ output, error?, steps, stack: BigInt64Array }` を返す |
| `runSource(source, maxSteps?)` | アセンブルして実行。`dist/` のランタイムには無い |

トラップ(ゼロ除算など)は例外ではなく `error` に入り、そこまでの `output` も残ります。

## VMの仕様

- 値はすべて64bit符号付き整数。算術はラップアラウンド、比較結果は 1 / 0。
- **オペランドスタック**(上限 65,536)、**コールスタック**(上限 10,000フレーム)。
- **ローカル変数**: フレームごとに 256 スロット (`load`/`store`)。未書き込みは 0。`ret` で破棄。引数と戻り値はオペランドスタックで受け渡します。
- **メモリ**: 65,536 セルの共有領域。静的アドレス (`gload`/`gstore`) と間接アドレス (`mload`/`mstore`) の両方でアクセス。
- **ステップ上限**: 既定 1億命令(無限ループ対策。CLIは `--max-steps`、JSは第2引数)。
- 不正なオペコード、途中で切れたオペランド、範囲外ジャンプ、スタック溢れ等はすべて `VmError`(種別 + 発生pc)になり、panicしません。

### イメージ形式

`"BVM" 0x01` の4バイトのマジックに続けてコード。各命令は「オペコード1バイト + リトルエンディアンのオペランド」。ジャンプ先はコード先頭(マジックの直後)からの絶対バイトオフセットです。

### 命令セット

| コード | ニーモニック | オペランド | 動作 |
| --- | --- | --- | --- |
| `0x00` | `halt` | — | stop execution |
| `0x01` | `nop` | — | do nothing |
| `0x02` | `push` | i64 | ( -- n ) push 64-bit immediate |
| `0x03` | `push8` | i8 | ( -- n ) push sign-extended 8-bit immediate |
| `0x04` | `pop` | — | ( a -- ) |
| `0x05` | `dup` | — | ( a -- a a ) |
| `0x06` | `swap` | — | ( a b -- b a ) |
| `0x07` | `over` | — | ( a b -- a b a ) |
| `0x10` | `add` | — | ( a b -- a+b ) |
| `0x11` | `sub` | — | ( a b -- a-b ) |
| `0x12` | `mul` | — | ( a b -- a*b ) |
| `0x13` | `div` | — | ( a b -- a/b ) traps on b=0 |
| `0x14` | `mod` | — | ( a b -- a%b ) traps on b=0 |
| `0x15` | `neg` | — | ( a -- -a ) |
| `0x20` | `and` | — | ( a b -- a&b ) |
| `0x21` | `or` | — | ( a b -- a|b ) |
| `0x22` | `xor` | — | ( a b -- a^b ) |
| `0x23` | `not` | — | ( a -- ~a ) |
| `0x24` | `shl` | — | ( a n -- a<<(n&63) ) |
| `0x25` | `shr` | — | ( a n -- a>>(n&63) ) arithmetic |
| `0x30` | `eq` | — | ( a b -- a==b ) |
| `0x31` | `ne` | — | ( a b -- a!=b ) |
| `0x32` | `lt` | — | ( a b -- a<b ) |
| `0x33` | `le` | — | ( a b -- a<=b ) |
| `0x34` | `gt` | — | ( a b -- a>b ) |
| `0x35` | `ge` | — | ( a b -- a>=b ) |
| `0x40` | `jmp` | u32 アドレス | jump to address |
| `0x41` | `jz` | u32 アドレス | ( c -- ) jump if c == 0 |
| `0x42` | `jnz` | u32 アドレス | ( c -- ) jump if c != 0 |
| `0x43` | `call` | u32 アドレス | push a call frame and jump |
| `0x44` | `ret` | — | pop the call frame and return |
| `0x50` | `load` | u8 | ( -- v ) read local slot of the current frame |
| `0x51` | `store` | u8 | ( v -- ) write local slot of the current frame |
| `0x52` | `gload` | u16 | ( -- v ) read memory cell (static address) |
| `0x53` | `gstore` | u16 | ( v -- ) write memory cell (static address) |
| `0x54` | `mload` | — | ( addr -- v ) read memory cell |
| `0x55` | `mstore` | — | ( v addr -- ) write memory cell |
| `0x60` | `print` | — | ( n -- ) write n in decimal plus newline |
| `0x61` | `putc` | — | ( c -- ) write Unicode scalar value c |

### アセンブリ構文

```asm
; コメント
start:                  ; ラベル(コードオフセットに名前を付ける)
    push 42             ; 10進 / 0x16進 / 'c' 文字リテラル
    jmp start           ; ジャンプ先はラベルまたは数値オフセット
    puts "hi\n"         ; マクロ: 1文字ごとの push + putc に展開
```

`push` は値が i8 に収まれば2バイトの `push8` に自動で縮みます。ニーモニックは大文字小文字を区別しません。

## 構成

| パス | 内容 |
| --- | --- |
| `src/opcode.rs` | 命令表(マクロ1箇所で定義)とデコーダ |
| `src/vm.rs` | インタプリタ |
| `src/asm.rs` / `src/disasm.rs` | アセンブラ(`assembler` フィーチャー、既定で有効)/ 逆アセンブラ |
| `src/wasm.rs` | wasm-bindgen バインディング(wasm32 のときだけコンパイル) |
| `src/main.rs` | ネイティブCLI |
| `examples/` | hello / fib(再帰)/ factorial / primes(篩) |
| `tests/vm.rs` | 命令・トラップ・アセンブラ・往復変換・サンプルのテスト |
| `web/` | Node用スモークテストと、`dist/` にコピーされるブラウザ用プレイヤーのページ |
| `scripts/build-wasm.sh` | wasmビルドと `dist/` の生成 |
