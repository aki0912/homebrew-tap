class IrodoriAne < Formula
  desc "Synthesize Japanese speech on Apple Silicon with Core ML"
  homepage "https://github.com/aki0912/irodori-ane"
  url "https://github.com/aki0912/homebrew-tap/releases/download/v0.5.0/irodori-ane-0.5.0-macos-arm64.tar.gz"
  sha256 "761210d738d238e896fe9f66ceca4644a92423d525b6b07f4f3681cd33e3390e"
  license "Apache-2.0"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install "bin/irodori-ane"
    share.install "share/irodori-ane"
  end

  def caveats
    <<~EOS
      The first setup of each 24 kHz mode needs Xcode and a Python environment.
      To prepare the default PDD2 model with uv, run these commands.
        brew install uv
        req="$(brew --prefix irodori-ane)/share/irodori-ane/requirements.txt"
        uv run --no-project --python 3.11 --with-requirements "$req" irodori-ane setup
      For high quality, append --mode high to the setup command and to irodori-ane say.
      After setup, try `irodori-ane say "こんにちは。"`.
      To use the previous 48 kHz model, pass --model v5-mf to irodori-ane say.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/irodori-ane --version")
    ENV["IRODORI_MODEL_DIR"] = (testpath/"models").to_s
    models = shell_output("#{bin}/irodori-ane models")
    assert_match "standard: pdd2 + w384-24k-w8a16.ane missing or incomplete", models
    assert_match "high: mf + w768-24k-w8a16.ane missing or incomplete", models
    assert_path_exists share/"irodori-ane/NOTICE"
    assert_path_exists share/"irodori-ane/requirements.txt"
    %w[prepare_pdd export export_pdd export_codec export_distilled].each do |tool|
      assert_path_exists share/"irodori-ane/tools/#{tool}.py"
    end
  end
end
