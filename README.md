# Homebrew tap for irodori-ane

[**irodori-ane**](https://github.com/aki0912/irodori-ane) は、macOS 15 以降の Apple Silicon Mac で日本語の文章を読み上げます。0.5.0 では標準モード（PDD2 + w384 W8A16）と高音質モード（v5-mf + w768 W8A16）を選べます。どちらも 24 kHz、モノラルです。

## インストール

[Homebrew](https://brew.sh/ja/) を使います。新しいモードの初回セットアップには Xcode の Core ML コンパイラ、インターネット接続と数 GB の空き容量が必要です。

```sh
brew install aki0912/tap/irodori-ane
```

### 旧版から更新する場合

```sh
brew update
brew upgrade aki0912/tap/irodori-ane
irodori-ane --version
```

従来の 48 kHz 版を使い続けるには、`irodori-ane say --model v5-mf "こんにちは。"` のように指定します。未導入の場合は `irodori-ane setup --model v5-mf` で準備できます。起動中の `worker` は再起動してください。

## 標準モードで読み上げる

新規インストールと旧版からの更新のどちらでも、初回はモデルを取得して Mac 上で変換します。次の例では uv で Python 3.11 と変換用のパッケージを用意します。

```sh
brew install uv
req="$(brew --prefix irodori-ane)/share/irodori-ane/requirements.txt"
uv run --no-project --python 3.11 --with-requirements "$req" irodori-ane setup
irodori-ane say "こんにちは。"
```

## 高音質モードを追加する

登録した声の再現性を重視するときは、`--mode high` を指定します。高音質モードだけを使う場合は、Xcode と uv を用意すれば標準モードのセットアップを省けます。

```sh
req="$(brew --prefix irodori-ane)/share/irodori-ane/requirements.txt"
uv run --no-project --python 3.11 --with-requirements "$req" irodori-ane setup --mode high
irodori-ane say --mode high "こんにちは。" -o hello.wav
```

セットアップ後は、どちらのモードでも Python やネット接続なしで読み上げられます。

## 配布元とライセンス

- [使い方とソースコード](https://github.com/aki0912/irodori-ane)
- [CLI と SHA-256](https://github.com/aki0912/homebrew-tap/releases/tag/v0.5.0)
- [従来の 48 kHz 版の Core ML モデル](https://github.com/aki0912/irodori-ane/releases/tag/coreml-v4.2)
- [モデルの出典と利用条件](https://github.com/aki0912/irodori-ane/blob/main/licenses/README.md)

プログラムのライセンスは [Apache License 2.0](https://github.com/aki0912/homebrew-tap/blob/main/LICENSE) です。他の人の声を使う場合は、必ず本人の明示的な同意を得てください。
