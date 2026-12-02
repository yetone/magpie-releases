class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5336/magpie-cli-darwin-arm64"
      sha256 "6501d2a869b3455b839e0f1c02508beb1c42fbc90970b0b0fbf7bf1d9e37718e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5336/magpie-cli-darwin-amd64"
      sha256 "30b3d65f56af1396cc0d72b393d37f63e441fe04c275fdebffb5f75a60ca1d50"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5336/magpie-cli-linux-arm64"
      sha256 "ab226870cca8245930f3b1880bbaf6903500f1c0bd02ee3244de3d05e73e95f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5336/magpie-cli-linux-amd64"
      sha256 "e995f10b0d1beb2f1099a0abf41faea597fbee56604c73c1238a1a9a3e5c9175"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
