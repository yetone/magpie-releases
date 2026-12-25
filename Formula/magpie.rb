class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7646/magpie-cli-darwin-arm64"
      sha256 "142bdff6270acca1e2ab6fa57f02b128d109fc7fdae84ce2413b94da17f42ba4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7646/magpie-cli-darwin-amd64"
      sha256 "64a86eb04f53e6f38d25dcbdbada2c6e3173be5b2f533993b9582d8f56016a7b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7646/magpie-cli-linux-arm64"
      sha256 "5313f5917890ef0cb427c98982fffee0dfc4dae0e5993905495cdb9b64068da0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7646/magpie-cli-linux-amd64"
      sha256 "59d83fd3b7f9327358ce3132e851d1084b930a568b45a7ed2570df3497c25d83"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
