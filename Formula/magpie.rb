class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7802/magpie-cli-darwin-arm64"
      sha256 "3f00a54cddda6a214fb5565afd9c89bb96d6953d644fce2987fb8f52214f4719"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7802/magpie-cli-darwin-amd64"
      sha256 "12025b2a5ccbf89288f938904f554c624b734f9dda0de0fa6317ca2c5c586d2d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7802/magpie-cli-linux-arm64"
      sha256 "42584c9d59a75bc9f88f9c6565d163e1d192bc563fb55f3177f5c712d47bc342"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7802/magpie-cli-linux-amd64"
      sha256 "42f4e7f0c0fad3d618812d12376a9f28020adcd9133a6ce1d7d53d949ca6a056"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
