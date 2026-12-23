class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7246/magpie-cli-darwin-arm64"
      sha256 "bf6820b1b327944a298e1120d9b168daa6cac46bebc339c47ef0c97a2f6227d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7246/magpie-cli-darwin-amd64"
      sha256 "5a5ca8e2cb14fc36d969909d446019797b9b8b00e5149ec0ebc1a886fecd80a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7246/magpie-cli-linux-arm64"
      sha256 "49a3ec7fadb0ebf742f343fc79411dd100e4d708c3c417f2f7960c2a57f17d21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7246/magpie-cli-linux-amd64"
      sha256 "b2c61736fdd688317849a92fb076e4af279422beacad0cd8d509c4e440fc064e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
