class IrodoriAne < Formula
  desc "Synthesize Japanese speech on Apple Silicon with Core ML"
  homepage "https://github.com/aki0912/irodori-ane"
  url "https://github.com/aki0912/homebrew-tap/releases/download/v0.2.0/irodori-ane-0.2.0-macos-arm64.tar.gz"
  sha256 "626445b9dab8d814f7934a86a18b5fd6d696fa4ede4aea14ecad0fd143930bd1"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "bin/irodori-ane"
    share.install "share/irodori-ane"
  end

  def caveats
    <<~EOS
      Run `irodori-ane setup` to download and verify the default model (2.24 GB).
      Then try `irodori-ane say "こんにちは。"`.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/irodori-ane --version")
    ENV["IRODORI_MODEL_DIR"] = (testpath/"models").to_s
    assert_match "missing or incomplete", shell_output("#{bin}/irodori-ane models")
    assert_path_exists share/"irodori-ane/NOTICE"
  end
end
