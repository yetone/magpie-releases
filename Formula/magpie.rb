class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5349/magpie-cli-darwin-arm64"
      sha256 "38ac1d2b5ffb5dcce2e359029cfa1e7ade555c5aa0e577f557a81ac09255ede0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5349/magpie-cli-darwin-amd64"
      sha256 "2c7f04294aef0b15684cd7f6be129869c4f3876460cdfba9c65965c6e475e97e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5349/magpie-cli-linux-arm64"
      sha256 "197c6a43315494449aea237bdbd35c144e679c03b646e687fd055ab359bfe4ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5349/magpie-cli-linux-amd64"
      sha256 "8ca61c6c89e091e2f2877aed04f0a079b5930b6e76ae4f8050ae6623a0a3b1ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
