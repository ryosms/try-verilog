# try-verilog

Verilog/SystemVerilog の学習や FPGA 開発に利用する以下の OSS ツールを使用します。

- Icarus Verilog
- Surfer
- Verible

---

# Icarus Verilog

Icarus Verilog は Verilog HDL のコンパイラ兼シミュレータです。

主な用途は以下の通りです。

- Verilogコードのコンパイル
- テストベンチの実行
- シミュレーション結果の生成
- VCD (Value Change Dump) ファイル出力
- CI/CDでの自動検証

FPGA 初心者が最初に学ぶシミュレータとして非常に定番です。Vivado や Quartus のような大規模開発環境を利用しなくても、RTL の動作確認を手軽に行えます。

## 主なコマンド

```bash
iverilog
vvp
```

コンパイルおよび実行例:

```bash
iverilog -g2012 -o sim.out tb.sv design.sv
vvp sim.out
```

## macOSでのインストール

```bash
brew install icarus-verilog
```

バージョン確認:

```bash
iverilog -V
```

## 公式サイト

- 公式サイト
  - https://steveicarus.github.io/iverilog/

- GitHub
  - https://github.com/steveicarus/iverilog

- インストールガイド
  - https://steveicarus.github.io/iverilog/usage/installation.html

---

# Surfer

波形ビューアです。

Icarus Verilog や Verilator などのシミュレータが出力した VCD / FST ファイルを閲覧できます。

主な特徴:

- VCD 対応
- FST 対応
- GHW 対応
- 高速な描画
- モダンな UI
- macOS ネイティブ対応

GTKWave の代替として利用されることが増えている比較的新しい波形ビューアです。

## 起動例

```bash
surfer waveform.vcd
```

## macOSでのインストール

```bash
brew install surfer
```

バージョン確認:

```bash
surfer --version
```

## 公式サイト

- 公式サイト
  - https://surfer-project.org/

- ドキュメント
  - https://docs.surfer-project.org/

- GitLab（本家リポジトリ）
  - https://gitlab.com/surfer-project/surfer

- ブラウザ版
  - https://app.surfer-project.org/

---

# Verible

Verible は SystemVerilog 開発支援ツール群です。

ソフトウェア開発における以下のツールに近い役割を持っています。

| ソフトウェア開発 | FPGA開発 |
| --- | --- |
| Ruff | Verible Lint |
| ESLint | Verible Lint |
| Prettier | Verible Format |

主な機能は以下の通りです。

## フォーマッタ

コードを自動整形します。

コマンド:

```bash
verible-verilog-format
```

実行例:

```bash
verible-verilog-format --inplace src/*.sv
```

## Linter

コーディング規約違反や危険な記述を検出します。

コマンド:

```bash
verible-verilog-lint
```

実行例:

```bash
verible-verilog-lint design.sv
```

## 構文チェック

SystemVerilog パーサとして利用できます。

コマンド:

```bash
verible-verilog-syntax
```

実行例:

```bash
verible-verilog-syntax design.sv
```

## Language Server

VSCode などのエディタから以下の機能を利用できます。

- シンタックスチェック
- フォーマット
- 定義ジャンプ
- コード補完

## macOSでのインストール

```bash
brew trust chipsalliance/verible
brew tap chipsalliance/verible
brew install verible
```

バージョン確認:

```bash
verible-verilog-lint --version
```

## 公式サイト

- 公式サイト
  - https://chipsalliance.github.io/verible/

- GitHub
  - https://github.com/chipsalliance/verible

- Homebrew Formula
  - https://github.com/chipsalliance/homebrew-verible

- Documentation
  - https://verible.readthedocs.io/

---

# おすすめ構成

実機なしで Verilog / SystemVerilog を学習する場合は、以下の組み合わせがおすすめです。

```text
Verible
   │
   ├─ フォーマット
   └─ Lint

Icarus Verilog
   │
   └─ シミュレーション

Surfer
   │
   └─ 波形確認
```

## 一括インストール

```bash
brew tap chipsalliance/verible

brew install verible
brew install icarus-verilog
brew install surfer
```

## 典型的な開発フロー

```text
ソースコード編集
        ↓
Verible Lint
        ↓
Verible Format
        ↓
Icarus Verilog
        ↓
VCD/FST出力
        ↓
Surferで波形確認
```

この 3 つだけで、Verilog / SystemVerilog の学習から小規模な FPGA 開発まで十分に行えます。特に「実機なしで学ぶ」場合の最小構成としておすすめです。