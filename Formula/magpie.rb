class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6023/magpie-cli-darwin-arm64"
      sha256 "0fafeb438659ef58f0f0187dcf0f1e2a8d3b8928e5ada97c8006fcf12f48e392"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6023/magpie-cli-darwin-amd64"
      sha256 "85f9ea92de1ec02e9bf9e58a7e3274ff9d09e541f9a081925f79c4cbb6256faa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6023/magpie-cli-linux-arm64"
      sha256 "e5a8b9464af5de85c4e4eff04f10a204839433c0e6cefb858938482f6b379b2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6023/magpie-cli-linux-amd64"
      sha256 "554d411ec7fa623939aed662878a67fee487bf5de9de2c06c881d22176e6e1d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
