class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5086/magpie-cli-darwin-arm64"
      sha256 "e9eb1ea7fbc55df4d8b189edf80f4233faf4efa07d088c029d4869e5c0e250d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5086/magpie-cli-darwin-amd64"
      sha256 "52ab481a89d3b3af29b7a0eadc9011e8803b8eb61e40e29e02afb9088235d866"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5086/magpie-cli-linux-arm64"
      sha256 "43592e52c31dcbf2b7c8b9d842df9a9fd5d704f6caa042740727cbe00784ad53"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5086/magpie-cli-linux-amd64"
      sha256 "04df734a7e1d011d2f4020f1907526781bbdbe64bdf91744f7b538c60f3c0b93"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
