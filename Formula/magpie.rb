class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7931/magpie-cli-darwin-arm64"
      sha256 "5b4e185b7b1761a80fee5ba800ccc4c47ddcf9ac644fdd83d805a52530e2dd43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7931/magpie-cli-darwin-amd64"
      sha256 "95532199d0b21915f5c122881b31002038a83cf6d77fc0858a98a63c703adbba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7931/magpie-cli-linux-arm64"
      sha256 "8b27dfcc884fd89b7c63d5d68bab8710a9fc9f28113257bfcada9f47e64cfe45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7931/magpie-cli-linux-amd64"
      sha256 "72965b8579a576bfbfc6bd0c5528cc244f71654a489d34d3ee234220efa11690"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
