class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5882/magpie-cli-darwin-arm64"
      sha256 "336221786a01c9e9c8120c19a1335536e72171f04d57f46343ac8c6c46ea0d5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5882/magpie-cli-darwin-amd64"
      sha256 "ee096b8da1e0dc7066188f857db7fd3831343dbe7d8547563bd4cd2fc264c0c0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5882/magpie-cli-linux-arm64"
      sha256 "f09b92341569c5783af000f5d76d5b2ff2b914eba3b5372a75ebd5c1de08767f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5882/magpie-cli-linux-amd64"
      sha256 "73b9aa67b4cd22658229d364060bbd49f753f0a1446f90ed27121508a9aec1a7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
