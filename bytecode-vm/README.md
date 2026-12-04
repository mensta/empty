# BVM — 独自言語・独自バイトコード・独自VM (Rust)

[![CI](https://github.com/mensta/rust-bytecode-vm/actions/workflows/ci.yml/badge.svg)](https://github.com/mensta/rust-bytecode-vm/actions/workflows/ci.yml)

小さなプログラミング言語と、その実行環境を一式ゼロから作ったプロジェクトです。

- **BVC**: C風の小さな言語(変数・式・`if`・`while`・関数)
- **コンパイラ / アセンブラ / 逆アセンブラ**: BVC → アセンブリ → バイトコード、およびその逆変換
- **BVM**: 39命令の独自命令セットを解釈実行するスタックマシン型VM
- **WebAssembly**: 同じVMが `wasm32-unknown-unknown` でブラウザと Node で動く(emscripten・WASI 不使用)

```
BVC ソース (.bvc) ─コンパイラ→ BVM アセンブリ (.basm) ─アセンブラ→ バイトコード (.bvm) ─→ VM で実行
```

![ブラウザ上のプレイヤーが 312 バイトのバイトコードを実行してマンデルブロ集合を描いている様子](docs/player.png)

上の画面は、BVC で書いたマンデルブロ集合のプログラムを 312 バイトのバイトコードにコンパイルし、ブラウザ内の wasm 版 VM で実行したものです。

## 特徴

- VM本体は**依存クレートなし**。ネイティブCLIとしても WebAssembly としても同じコードが動きます。
- wasm版のJSとの橋渡しは wasm-bindgen のみで、`.wasm` のimportは wasm-bindgen のグルー3関数だけです(`web/smoke.mjs` が検証します)。
- ブラウザ向けには**バイトコードだけを配布**できます。配布物にはソースも、コンパイラもアセンブラも入りません。
- 不正なバイトコードや巨大な入力でも panic せず、位置つきのエラーになります。

## 必要なもの

- Rust(stable。1.97 で確認)
- wasm ビルドをする場合のみ: `wasm32-unknown-unknown` ターゲット、wasm-bindgen-cli 0.2.130、Node.js、任意で binaryen の `wasm-opt`

## 使い方

```bash
cargo test                                          # VM 13件 + コンパイラ 18件
cargo run --release -- run examples/mandelbrot.bvc  # BVC をコンパイルして実行
cargo run --release -- run examples/fib.basm        # アセンブリを実行 => 6765
cargo run --release -- build examples/collatz.bvc -o collatz.bvm   # .bvc / .basm → イメージ
cargo run --release -- emit-asm examples/fizzbuzz.bvc              # コンパイラが出すアセンブリを見る
cargo run --release -- disasm collatz.bvm
cargo run --release -- ops                          # 命令一覧
```

## BVC — C風の小さな言語

```c
// 再帰フィボナッチ
fn fib(n) {
    if n < 2 { return n; }
    return fib(n - 1) + fib(n - 2);
}

let i = 0;
while i < 10 {
    print(fib(i));
    i += 1;
}
```

- **値**: 64bit符号付き整数だけ。リテラルは10進(`1_000`)、16進(`0xff`)、文字(`'A'`、`'\n'`)。
- **変数**: `let x = 式;` で宣言、`x = 式;` と `+= -= *= /= %=` で代入。ブロックスコープで、内側での再宣言(シャドーイング)可。
- **グローバル**: トップレベル(どのブロックにも入っていない場所)の `let` はグローバル変数になり、関数からも読み書きできます。それ以外はすべてローカルです。
- **制御**: `if` / `else if` / `else`、`while`、`break`、`continue`。波括弧は必須、条件の丸括弧は任意です。
- **関数**: `fn 名前(引数, ...) { ... }` をトップレベルに定義。再帰・相互再帰・定義より前での呼び出しができます。`return` せずに終わると 0 を返します。引数の個数はコンパイル時に検査されます。
- **トップレベルの文**がメインプログラムで、上から順に実行されます。
- **コメント**: `// ...` と `/* ... */`。

演算子(下ほど強く結合)。C と違い、ビット演算は比較より強く結合するので `a & 1 == 0` は `(a & 1) == 0` です。

| 演算子 | 内容 |
| --- | --- |
| `\|\|` | 論理和(短絡評価、結果は 0/1) |
| `&&` | 論理積(短絡評価、結果は 0/1) |
| `== != < <= > >=` | 比較(結果は 0/1) |
| `\|` | ビット和 |
| `^` | 排他的論理和 |
| `&` | ビット積 |
| `<< >>` | シフト(`>>` は算術シフト) |
| `+ -` | 加減 |
| `* / %` | 乗除・剰余(0 で割ると実行時トラップ) |
| `-x !x ~x` | 符号反転・論理否定・ビット反転 |

組み込み関数:

| 関数 | 内容 |
| --- | --- |
| `print(x)` | 10進数と改行を出力 |
| `putc(c)` | 文字を1つ出力(Unicode コードポイント) |
| `puts("...")` | 文字列リテラルを出力(文字列が使えるのはここだけ) |
| `peek(addr)` / `poke(addr, value)` | VM メモリ(65,536セル)の読み書き。配列の代わりに使えます |

グローバル変数はメモリの末尾(65535番地)から下向きに割り当てるので、`peek`/`poke` は 0 番地側から自由に使えます。

制限: 1関数あたりのローカル変数は 256 個まで。ネストは 100 段、1つの式の二項演算子は 500 個までで、超えるとコンパイルエラーになります(巨大な入力でもコンパイラがスタックを使い切らないための上限)。文字列型・配列型・浮動小数点はありません。

コンパイルエラーは行と桁つきで出ます(例: `line 2, column 7: undefined variable \`b\``)。

コード生成は素直なスタックマシン向けで、最適化は「負のリテラルの畳み込み」だけです。`emit-asm` で生成結果を読めます。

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
| `pkg/nodejs/` | コンパイラ + アセンブラ + VM(約103KB) | Node モジュール。`web/smoke.mjs` が使う |
| `dist/` | **VMのみ**のランタイム(約50KB)+ ビルド済みの `programs/*.bvm` | ブラウザ向けの配布物 |

#### バイトコードのみの配布 (`dist/`)

`dist/` はそのまま静的配信できる自己完結のディレクトリで、**BVC やアセンブリのソースを一切含みません**。

- サンプル(BVC 4本とアセンブリ4本)はビルド時にネイティブCLI(`bvm build`)で `.bvm` イメージ(38〜312バイト)に変換され、それだけが配布されます。
- ランタイムは `--no-default-features`(`compiler` と `assembler` フィーチャー無効)でビルドした別のwasmで、コンパイラとアセンブラのコード自体が入っていません。エクスポートは `run` と `disassemble` だけです。
- ページ(`web/index.html` → `dist/index.html`)は `.bvm` を取得して16進ダンプを表示し、wasm内のインタプリタで実行します。手元の `.bvm` ファイルを開いて実行することもできます。
- 「Disassemble」の表示は配布されたバイトコードから逆生成したもので、元のラベル名やコメントは含まれません。

JS API(`pkg/nodejs/bvm.d.ts`):

| 関数 | 内容 |
| --- | --- |
| `compile(source)` | BVC ソース → イメージ (`Uint8Array`)。コンパイルエラーは例外。`dist/` のランタイムには無い |
| `compileToAsm(source)` | BVC ソース → アセンブリのテキスト。`dist/` のランタイムには無い |
| `assemble(source)` | アセンブリ → イメージ (`Uint8Array`)。構文エラーは例外。`dist/` のランタイムには無い |
| `disassemble(image)` | イメージ → 再アセンブル可能なテキスト |
| `run(image, maxSteps?)` | 実行。`{ output, error?, steps, stack: BigInt64Array }` を返す |
| `runSource(source, maxSteps?)` | アセンブルして実行。`dist/` のランタイムには無い |

トラップ(ゼロ除算など)は例外ではなく `error` に入り、そこまでの `output` も残ります。

## 性能の目安

1命令ずつ解釈する素朴なインタプリタなので、計算の詰まった処理はネイティブよりかなり遅くなります。開発時の一例(同じマシンでの実測):

| 処理 | Rust 直書き | BVM(ネイティブ) | BVM(wasm、Node) |
| --- | --- | --- | --- |
| 再帰 fib(32)、約 7,750 万命令 | 5.7 ms | 約 0.8 秒 | 約 1.0 秒 |
| 2,000 万回のループ、3.2 億命令 | 9.7 ms | 約 2.7 秒 | 約 3.7 秒 |

- スループットは毎秒およそ 1 億命令(wasm では 8,000〜9,000 万命令)。
- wasm にすることによる低下は 1.2〜1.4 倍程度で、遅さの大半は解釈実行そのものによるものです。
- コンパイラの出力は手書きアセンブリとほぼ同じ命令数です(上の2例で同数〜6%増)。

## バイトコードの読みにくさについて

`.bvm` には変数名・関数名・コメント・`if`/`while` の構造は残りませんが、処理の手順と定数はすべて入っています。形式は単純で、`bvm disasm` や配布ページの「Disassemble」で命令列に戻せます。逆アセンブラを配布物から外しても、命令の意味はランタイムの wasm から復元できます。

つまりこれは**難読化であって秘匿ではありません**。APIキーなどの秘密情報をバイトコードに入れても守れません。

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
| `src/compiler.rs` | BVC コンパイラ: レキサ・パーサ・コード生成(`compiler` フィーチャー、既定で有効) |
| `src/asm.rs` / `src/disasm.rs` | アセンブラ(`assembler` フィーチャー、既定で有効)/ 逆アセンブラ |
| `src/wasm.rs` | wasm-bindgen バインディング(wasm32 のときだけコンパイル) |
| `src/main.rs` | ネイティブCLI |
| `examples/*.bvc` | BVC: fizzbuzz / collatz / sieve(`peek`/`poke`)/ mandelbrot(固定小数点) |
| `examples/*.basm` | 手書きアセンブリ: hello / fib(再帰)/ factorial / primes(篩) |
| `tests/vm.rs` | 命令・トラップ・アセンブラ・往復変換・サンプルのテスト |
| `tests/compiler.rs` | BVC の式・スコープ・制御・関数・エラー・上限・サンプルのテスト |
| `web/` | Node用スモークテストと、`dist/` にコピーされるブラウザ用プレイヤーのページ |
| `scripts/build-wasm.sh` | wasmビルドと `dist/` の生成 |
| `.github/workflows/ci.yml` | CI: テスト、clippy、wasmビルド、スモークテスト |

## ライセンス

[MIT](LICENSE)
