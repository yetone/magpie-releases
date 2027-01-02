class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8264/magpie-cli-darwin-arm64"
      sha256 "157e146ba4f22c3eba7d22a7754142e07d25cf77be3d5fa3cb4f617f2bc4c958"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8264/magpie-cli-darwin-amd64"
      sha256 "2481a3fa0efb6cf224356c6ee6ce8b16cfed6092a4b2a5f52a022e80a59d3565"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8264/magpie-cli-linux-arm64"
      sha256 "3a3085abab06aacc40d8d66453d25041be45206d0d2103fabfd9e8cb5adf26cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8264/magpie-cli-linux-amd64"
      sha256 "8b40cfc849114ce3e51d7149849c6d4608bc7c6f10046b7e16703a31fbe206ea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
