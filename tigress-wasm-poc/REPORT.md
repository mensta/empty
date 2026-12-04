# 検証レポート: Tigress Virtualize → Emscripten → WebAssembly

**日付**: 2026-12-04
**目的**: C言語のコア関数をTigressの`Virtualize`変換で仮想化し、Emscripten(`emcc`)でWebAssemblyにコンパイルして、実際に動く`.wasm`ができること、かつ仮想化でロジックが読みにくくなっていることをエンドツーエンドで検証する。

**環境**: クラウドのClaude Codeセッション(Linux/x86_64コンテナ)。Tigress 4.2.1、Emscripten (emsdk) 最新版(emcc 7.0.1)。

---

## 1. Tigressは導入できたか / ライセンス・ダウンロードの実際

**導入できた。** `https://tigress.wtf`(`tigress.cs.arizona.edu`と同内容)から公式手順通りに取得した。

- ダウンロードページ(`tigress-download.html`)に Linux x86_64 用 `tigress-4.2.1-full.zip`(全プラットフォーム同梱、約115MB)への直リンクがあった。
- リンクを叩くと、**University of Arizona の正式なEULA(End-User License Agreement, Tech Transfer File UA14-135)に同意するフォーム**が表示された。フォームは `Name` / `Institution` / `Email` の入力と「Accept & Download」ボタンのみで、即時ダウンロードが始まる仕組み(人間の審査や支払いは不要)。
  - ライセンス条文の要旨: 研究・評価目的は無償・非独占・譲渡不可のアクセス権。商用利用は別途Arizona大学からのライセンスが必要。逆コンパイル・再配布は禁止。
- **個人情報の扱い**: このフォームへの送信は本物の法的同意行為であり、ユーザー自身のメールアドレスを使うかどうかはユーザーに確認を取った。ユーザーの指示に従い、使い捨てメールサービス(temp-mail.io, 生成アドレス `gk5vht92bi@gmeenramy.com`)を発行し、Name欄は汎用値("Research User" / "Independent Research")で送信した。ユーザーの実名・実メールは一切送信していない。
- 取得したバイナリ: `tools/tigress/4.2.1/Linux-x86_64/{tigress,tigress_post}`(x86_64 PIE ELF、デバッグ情報付き)。`tigress --Version`で正常起動を確認済み。

**結論**: Tigressは無料で正規に入手できる。ネットワーク遮断のブロッカーは発生しなかった(`tigress.wtf`, `tigress.cs.arizona.edu` は許可されていた)。唯一の「つまずき」は個人情報を伴うEULA同意フローで、ここはユーザーの判断を仰いだ。

---

## 2. `--Compiler=emcc` → emcc → WASM の経路は通ったか

**通った。** Emscripten は `emsdk`(GitHubの`emscripten-core/emsdk`)から取得し、`./emsdk install latest && ./emsdk activate latest && source emsdk_env.sh` で導入(emcc 7.0.1 / Node 24.19.0)。GitHub自体は本セッションのネットワークポリシーで直接ブロックされていたが、`add_repo`ツールで匿名read-onlyのgit clone経路が提供され、そこから正常に取得できた(詳細は§4)。

Tigressの `wasm.html` ドキュメントに載っている公式レシピ:

```
tigress -I $EMSDKPATH --Compiler=emcc --Environment=wasm:Linux:Emcc:4.6 \
  --Transform=Flatten --Functions=fib --out=obf.c foo.c
emcc -I $EMSDKPATH -O2 obf.c --emrun -o wasm.html -s WASM=1 ...
```

を土台にしたが、**手元のTigress 4.2.1では `--Environment=wasm:Linux:Emcc:4.6` ではなく `wasm:Linux:Emcc:0` が正しい値**だった(`tigress --DumpMachineModel=all` で確認。利用可能なのは `wasm_Linux_Emcc_0` と `wasm_Android_Emcc_0` のみ)。ドキュメントのバージョン番号はTigressやEmscriptenのバージョンに追従していないため、実機で確認する必要がある。

最終的に使ったコマンド(`-I $EMSDKPATH` は、C++標準ヘッダ(`include/c++/v1`)がこのEmscriptenバージョンのレイアウトに存在しないため、プレーンCのみを使う本PoCでは不要だった):

```bash
export TIGRESS_HOME=.../tools/tigress/4.2.1/Linux-x86_64
export PATH="$TIGRESS_HOME:$PATH"
source emsdk_env.sh   # emcc をPATHに乗せる(Tigressがemccを内部的に呼ぶため必須)

# Virtualizeのみ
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
```

さらに余力でEncodeArithmetic/EncodeLiterals/不透明定数も重ねたフルパイプライン:

```bash
tigress \
  --Compiler=emcc --Environment=wasm:Linux:Emcc:0 \
  --Transform=InitEntropy  --Functions=compute_license_score --InitEntropyKinds=vars \
  --Transform=InitOpaque   --Functions=compute_license_score --InitOpaqueStructs=list,array,env \
  --Transform=EncodeLiterals  --Functions=compute_license_score \
  --Transform=EncodeArithmetic --Functions=compute_license_score \
  --Transform=Virtualize   --VirtualizeDispatch=switch --Functions=compute_license_score \
  --Transform=CleanUp      --CleanUpKinds=names \
  --out=build/obf_full.c src/core.c

emcc -O2 -fwrapv build/obf_full.c -o build/full/core.js \
  -s WASM=1 -s ASSERTIONS=1 -s ALLOW_MEMORY_GROWTH=1 \
  -s AGGRESSIVE_VARIABLE_ELIMINATION=1 -s ERROR_ON_UNDEFINED_SYMBOLS=0 \
  -s ENVIRONMENT=node -fmacro-backtrace-limit=0
```

両方とも **警告のみ(エラーなし)で `.wasm`+`.js` を生成**できた。`-fwrapv` はTigressがEncodeArithmetic使用時に明示的に警告してくる必須フラグ(符号付き整数オーバーフローの未定義動作をコンパイラに最適化で悪用させない)。

再現用の完全なスクリプトは `scripts/run_all.sh` に置いた(クリーンな状態から実行して本レポートの数値を再生成済み)。

---

## 3. 出力は本当に仮想化されていたか(素実装との可読性比較)

対象関数 `compute_license_score`(四則演算+分岐+ループ、ソース~90行)を3種類でビルドして比較した。

| ビルド | 内容 | `.wasm`サイズ | `wasm2wat`出力行数 | `main`関数の逆アセンブル行数 |
|---|---|---|---|---|
| **baseline** | 素のemcc(Tigressなし) | 8,782 B | 2,921行 | 312行 |
| **virtualize** | `--Transform=Virtualize` のみ | 10,438 B | 3,392行 | 783行(**2.5倍**) |
| **full** | InitEntropy+InitOpaque+EncodeLiterals+EncodeArithmetic+Virtualize | 21,110 B | 7,342行 | 2,489行(**8.0倍**) |

### 具体的な可読性の違い

1. **ソースリテラルの消失**: `core.c`中の定数 `13`, `17`, `100003`(スコア計算のマジックナンバー)は、baselineの`.wat`には `i32.const 13` のようにそのまま平文で現れる。Virtualize版・Full版の`.wat`には**これらの定数が1つも平文のi32.constとして現れない**(バイトコード/分岐先テーブルや算術エンコードの中に埋め込まれ、逆アセンブルしても元の数値が直接読めない)。

   ```
   const 13:     baseline=1  virtualize=0  full=0
   const 17:     baseline=1  virtualize=0  full=0
   const 100003: baseline=1  virtualize=0  full=0
   ```

2. **ジャンプテーブル(VMディスパッチャ)の出現**: baselineの`main`には`br_table`(switch用ジャンプテーブル)が1つも無い(単純なif/elseは`br_if`で実装される)。Virtualize版には**約100エントリの`br_table`が2個**、Full版には**約215エントリの巨大な`br_table`が1個**出現する。これはTigressが生成した仮想マシンのオペコード・ディスパッチループそのもので、「関数ロジック→オペコード列→巨大switchで逐次実行」という典型的なVM構造が`.wasm`レベルでも消えずに残っていることを意味する。

3. **関数の肥大化**: 同じロジックを実装する`main`(静的関数`compute_license_score`は`-O2`でインライン化される)が、baselineの312行から、Virtualize版では783行、Full版では2,489行まで膨張。制御フローの複雑さが大幅に増し、人間が目で追って元のロジックを再構築するコストが跳ね上がる。

4. **(正直な限定事項)関数・変数名は3ビルドとも既に失われている**: `-O2`最適化ビルドではTigress適用前でも、Emscripten/LLVMがシンボル名(`--Nameセクション`)をデバッグ情報なしでは出力しないため、baselineの`.wasm`にも`compute_license_score`という名前は残らない。したがって「識別子名の可読性」については、本PoCの比較対象は**Tigressの`CleanUp`(名前のリネーム)の効果ではなく、制御フロー構造とリテラルの隠蔽効果**である点を明記しておく。ソースコードレベル(`.c`ファイル)では`CleanUpKinds=names`により`compute_license_score`等の識別子はすべて`_jXXX`のような無意味な名前に変換されている(`build/obf_virtualize.c`, `build/obf_full.c`を参照)ので、ソース漏洩に対する防御としては機能している。

5. **出力されていない部分**: `main`関数内のprintf書式文字列 `"key=%d tier=%d rounds=%d score=%d\n"` は3ビルドとも平文で`.wasm`に残っている。これは`--Functions=compute_license_score`で対象関数のみを変換したためで、`main`自身や文字列リテラルは意図的に対象外にしている(現実のプロダクトでも全関数・全文字列を仮想化すると性能コストが爆発するため、対象関数を絞るのが通常の運用)。

### 正当性(出力が元のロジックと同じ結果を返すか)

Native(gcc)・baseline WASM・Virtualize WASM・Full WASM の4種類を、5パターンの入力(通常値、大きい値、0、負数など)で実行し、**全て完全一致**を確認した:

```
key=123456 tier=4 rounds=20     score=17152   (全4ビルドで一致)
key=987654 tier=7 rounds=50     score=18449   (全4ビルドで一致)
key=1      tier=1 rounds=100    score=2399    (全4ビルドで一致)
key=0      tier=0 rounds=1      score=172     (全4ビルドで一致)
key=-5     tier=9 rounds=7      score=4732    (全4ビルドで一致)
key=123456 tier=4 rounds=2000000 score=21156  (負荷テスト、全4ビルドで一致)
```

---

## 4. つまずきと回避方法

| 事象 | 原因 | 回避 |
|---|---|---|
| `github.com` への直接アクセスが403 | セッションのネットワークポリシーで未アタッチのリポジトリはブロック | `add_repo`ツールで`emscripten-core/emsdk`の匿名read権限を取得し、`git clone --depth 1`で解決 |
| `tigress --Environment=wasm:Linux:Emcc:4.6`が存在しない | 公式ドキュメント(`wasm.html`)のバージョン番号例が古い(4.6はEmscripten側のバージョンに紐づくTigress内部の機械モデル名で、手元のTigress 4.2.1では`0`のみ提供) | `tigress --DumpMachineModel=all \| grep wasm`で実在する環境名を確認してから指定 |
| `tigress: unknown option '--CleanUpKind=names'` | Tigress v4系でフラグ名が複数形`--CleanUpKinds`に変更されていた(ドキュメントの例が単数形のまま) | `--Help`相当のエラーメッセージがtypo候補を出してくれるので対応 |
| `CANNOT-LOAD-EXTERNAL-TYPE: timespec` | `#include <time.h>`を加えたソースで、musl(wasiターゲットのlibc)の`struct timespec`定義にある無名ビットフィールド`int :0;`をTigressのCleanUpが誤って名前付き(`_jk`)にリネームし、Clangが「named zero-width bitfield」エラーで拒否 | 本PoCでは`<time.h>`(InitEntropyのthreadエントロピー用)を使わず回避。実運用でtimespecが必要な場合は、該当ヘッダをTigressの処理対象外にする(`--SkipFunctions`等)か、Tigress側のIssueを確認する必要がある |
| `'--UpdateEntropyKinds=thread' not implemented on WASM` | `InitEntropy`のデフォルトエントロピー種別`thread`がWASM/Emccターゲットでは未実装 | `--InitEntropyKinds=vars`を明示指定(スレッドではなく変数ベースのエントロピー) |
| `OPAQUE-INIT: Opaque not properly initialized` | `EncodeArithmetic`が不透明述語(opaque predicate)の初期化を要求するが、`InitOpaque`を先行させていなかった | `--Transform=InitOpaque --InitOpaqueStructs=list,array,env`を`EncodeArithmetic`/`Virtualize`より前に実行 |
| EncodeArithmetic使用時の警告 | 符号付き整数オーバーフローの未定義動作に依存するコード変換パターンがあり、コンパイラの最適化でオーバーフロー前提が壊れる可能性 | `emcc`に`-fwrapv`を付与(Tigress自身が警告メッセージで明示的に推奨) |
| EULA同意フォームへの個人情報送信 | University of Arizonaの正規ダウンロードゲートがName/Institution/Emailを要求 | ユーザーに確認し、使い捨てメールアドレス(temp-mail.io)と汎用値を使用。実メール・実名は一切使用していない |

いずれも「ネットワーク遮断で進められなかった」ものはなく、全てTigress/Emscripten側のバージョン差異やAPI仕様の問題で、ドキュメントを読み直す・公式のDumpMachineModel等の自己診断コマンドを使うことで解決できた。

---

## 5. サイズ・性能差

`rounds=2,000,000`(ループを200万回実行)での実行時間比較(Node.js上、3回平均に近い値):

| ビルド | `.wasm`サイズ | 実行時間(node起動込み) | baseline比 |
|---|---|---|---|
| baseline | 8,782 B | ~43 ms | 1.0x |
| virtualize | 10,438 B(+19%) | ~310 ms | **約7.2倍** |
| full | 21,110 B(+140%) | ~2,450 ms | **約57倍** |

Virtualize単体でも実行時間が7倍前後に増え、EncodeArithmetic/EncodeLiterals/不透明定数を重ねたFull版ではさらに8倍近く悪化し、baseline比で約57倍になった。これは「VMディスパッチャによる間接実行コスト」と「算術エンコードによる余分な演算」が積み重なった結果で、Tigressの仮想化が実際に安くはない保護であることを裏付ける。**対象を本当に守りたいコア関数(ライセンス検証やスコア計算の心臓部)だけに絞って適用するのが現実的な運用方針**だとわかる。

---

## 6. Rustプロジェクトに組み込む場合の所感

今回のPoCは「コア関数だけCで書いてFFI越しに呼ぶ」ケースを直接検証したわけではないが、ここまでの結果から言える現実的な見立て:

- **経路自体は通る**: Tigressは「C→Cソース変換」なので、Rust側のビルドパイプラインに割り込ませるのは原理的に難しくない。`build.rs`で
  1. 保護したいロジックを素のC(`core.c`)として用意
  2. `tigress --Compiler=emcc ...`で`obf.c`を生成
  3. `emcc`(または`clang --target=wasm32-unknown-unknown`+手動リンク、あるいは`cc`クレート経由でネイティブ向けなら普通のclang/gcc)でコンパイル
  4. Rust側は`extern "C"`でFFI宣言し、生成された`.o`/`.a`をリンク

  という手順をスクリプト化するだけで組み込める。wasm-bindgenやwasm-packのRust→WASMパイプラインと直接競合しないので、「Rustで書いた本体 + Cで書いた守りたいコア関数(Tigressで仮想化)+ wasm-bindgenでJS/TSからRust本体を呼ぶ」という構成も可能(ただし最終的に1つの`.wasm`にまとめるにはリンクの工夫が必要で、RustのwasmターゲットとEmscriptenのwasmターゲットではABIやランタイム初期化が異なるため、単純にオブジェクトを混ぜるのではなく、EmscriptenでビルドしたモジュールをJS側から別モジュールとして呼ぶか、`wasm32-unknown-unknown`向けにTigressの`--Environment`を新規定義する必要がある点に注意)。

- **現実的なコスト**: 今回測った7〜57倍の実行時間増加を踏まえると、Rust製アプリの「ごく小さいコア判定ロジック(ライセンスチェック、スコア式など)」のみを対象にするのが妥当。ループの激しい処理全体を仮想化するとUXに影響が出るレベルで遅くなる。

- **保守コスト**: Tigressが生成するCコードはビルドごとに(seedを変えれば)差分が出る「多様化(diversifying)」仕様のため、デバッグ時は非obfuscated版と常に並行してビルド・テストする体制(今回の`run_all.sh`のような構成)が実質必須になる。CIに組み込むなら「Tigress版のビルド成功 + 既知入出力の一致」を自動テストにしておくのが良い。

- **ライセンス運用**: 研究/評価目的は無償だが、商用製品に組み込んで配布する場合は別途Arizona大学との商用ライセンスが必要になる点を、プロダクト化前に確認・契約しておく必要がある。

---

## 付録: ディレクトリ構成

```
tigress-wasm-poc/
├── REPORT.md                  本レポート
├── src/core.c                 保護対象のサンプルC(ライセンス検証風のスコア計算)
├── src/tigress.h              Tigress付属ヘッダ(tigress --MakeTigressDotHで生成)
├── scripts/run_all.sh         全工程を再現する実行スクリプト(このレポートの数値の再生成元)
├── tools/tigress/4.2.1/...    取得したTigressバイナリ本体(Linux-x86_64)
├── build/
│   ├── core_native            gccネイティブビルド(基準値)
│   ├── baseline/core.{js,wasm,wat}   Tigressなし、素のemcc
│   ├── obf_virtualize.c       Tigress Virtualize後のC(確認用)
│   ├── virtualize/core.{js,wasm,wat} Virtualizeのみ
│   ├── obf_full.c             Tigress フルパイプライン後のC(確認用)
│   └── full/core.{js,wasm,wat}       InitEntropy+InitOpaque+EncodeLiterals+EncodeArithmetic+Virtualize
├── docs/snippet_*.wat          各ビルドのmain関数の逆アセンブル抜粋(可読性比較用)
└── logs/                      Tigress/emccの実行ログ(トラブルシュート経過含む)
```

(`/home/user/emscripten-core/emsdk/` にEmscripten SDK本体があるが、これはプロジェクトディレクトリ外(別途cloneした場所)にある。)
