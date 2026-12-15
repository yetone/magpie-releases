class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6516/magpie-cli-darwin-arm64"
      sha256 "4650c3bd12ed94158119e666cf5e2b87ac204156db222057805a03f91c561dca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6516/magpie-cli-darwin-amd64"
      sha256 "2628e9e9c77ed4f9902cf8bc9641cdaa29ebd5ee2e296663d1bcd5db8a8b0c18"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6516/magpie-cli-linux-arm64"
      sha256 "986a85f56362322abc9eb8d7c31e4ff1a85b3ecf401d4f2fd38d8214f2ad7f0d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6516/magpie-cli-linux-amd64"
      sha256 "3b6456746e0c29b9f23d7dd3640dab65bd8ceb6ad1780e17087b60a59709441b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
