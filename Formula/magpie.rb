class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6830/magpie-cli-darwin-arm64"
      sha256 "125349302c095725e08618ca81ccc4dd716d3d2d4ca3bda1bba15a99ac5b8088"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6830/magpie-cli-darwin-amd64"
      sha256 "4ec44a160220d4f55a12c88f72a36961fcda9885cd0acbbe5cd90b75e985e2dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6830/magpie-cli-linux-arm64"
      sha256 "ba9be14b29ba3f78ba8ee510917d1d05f86186863badc60c6b30977667636af5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6830/magpie-cli-linux-amd64"
      sha256 "743939fc29d055d71346446080ebc9115d83978aead3a060ce000644301aff1a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
