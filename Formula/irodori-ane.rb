class IrodoriAne < Formula
  desc "Synthesize Japanese speech on Apple Silicon with Core ML"
  homepage "https://github.com/aki0912/irodori-ane"
  url "https://github.com/aki0912/homebrew-tap/releases/download/v0.4.0/irodori-ane-0.4.0-macos-arm64.tar.gz"
  sha256 "ae28f5b8ea007e813348d6224d0d5884649332234602747b8dc0cfa4cd5a9424"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "bin/irodori-ane"
    share.install "share/irodori-ane"
  end

  def caveats
    <<~EOS
      Run `irodori-ane setup` to install the default model or upgrade existing bundles to W8A16.
      The first install downloads about 1.93 GB. Upgrading from 0.2.0/0.3.0 downloads about 284 MB.
      If you also use v5, run `irodori-ane setup --all` (upgrade download about 524 MB).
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
