class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5229/magpie-cli-darwin-arm64"
      sha256 "b7e52fb436ae9fc012bf90f8dc8b5f0e9971fca93a69f4984c299236672e37e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5229/magpie-cli-darwin-amd64"
      sha256 "083922fd96533d7bd741e43588078ca082c90b41ae060b6f87b9de4df5be5176"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5229/magpie-cli-linux-arm64"
      sha256 "a833990d1c695ad0e2329c91d83f98fdd566020413d685622ab130853f82df23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5229/magpie-cli-linux-amd64"
      sha256 "c6f932c3bc81de5db033373b21a3ec7d212dd56add4c237af4062b2e8e165896"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
