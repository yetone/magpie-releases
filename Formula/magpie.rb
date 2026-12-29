class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8015/magpie-cli-darwin-arm64"
      sha256 "f4219871d534487f106a631fb394b4cf99e5f7f7e4df3765d12cd4bab4969a12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8015/magpie-cli-darwin-amd64"
      sha256 "5f1b417c600b14cd2ef0d5b58cee8a19047b1ef16219570500f5cfd28476f16b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8015/magpie-cli-linux-arm64"
      sha256 "223688bc2c5dc2fd6f314bc708a4fa6871e3593612656e849b609b0fe0d047a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8015/magpie-cli-linux-amd64"
      sha256 "da8a6b913cc0f4588b0b5557a23c5ce3d247c33cca1cf2531c7cefd50ed52a68"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
