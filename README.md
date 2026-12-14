# Homebrew tap for irodori-ane

[**irodori-ane**](https://github.com/aki0912/irodori-ane) は、Apple Silicon 搭載 Mac で日本語の文章を読み上げるコマンドです。macOS 15 以降と [Homebrew](https://brew.sh/ja/) が必要です。

```sh
brew install aki0912/tap/irodori-ane
irodori-ane setup
irodori-ane say "こんにちは。"
```

初回の `setup` で約 1.93 GB のモデルをダウンロードします。以後の音声合成はオフラインで動作します。WAV ファイルに保存する場合は `irodori-ane say "こんにちは。" -o hello.wav` と指定します。

## 更新

```sh
brew update
brew upgrade aki0912/tap/irodori-ane
irodori-ane setup
```

0.2.0 / 0.3.0 からの更新では既存の GGUF を再利用し、軽量・高速化した W8A16 モデル（`mf.ane` と `codec.ane`、計約 284 MB）へ自動で置き換えます。v5 も導入している場合は `irodori-ane setup --all`（約 524 MB）、v5 だけを使う場合は `irodori-ane setup --model v5` を実行してください。

## 配布元とライセンス

- [使い方とソースコード](https://github.com/aki0912/irodori-ane)
- [CLI と SHA-256](https://github.com/aki0912/homebrew-tap/releases)
- [変換済みモデル](https://github.com/aki0912/irodori-ane/releases/tag/coreml-v4.2)
- [出典と各モデルの利用条件](https://github.com/aki0912/irodori-ane/blob/main/licenses/README.md)

プログラムのライセンスは [Apache License 2.0](LICENSE) です。他の人の声を使う場合は、必ず本人の明示的な同意を得てください。
