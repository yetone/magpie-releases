class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7325/magpie-cli-darwin-arm64"
      sha256 "9e15712357b4e4525145e3a4d25d8bdbe6a537f1ab50c2c582fa7f3b392e62d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7325/magpie-cli-darwin-amd64"
      sha256 "6801ec2274de503660e37cd2989ebf6d016f964331f11d3904dbc8ac3988e7ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7325/magpie-cli-linux-arm64"
      sha256 "743bd5e9939832575cdc4cc7de95c01aa9efffe681b4471e45539cb5560c9dcc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7325/magpie-cli-linux-amd64"
      sha256 "1b21e4fae41cfbf0b0e868a2f4083f1efb1e17d4940d31b7f5aef7105f25509b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
