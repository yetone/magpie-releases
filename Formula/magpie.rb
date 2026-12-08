class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5935/magpie-cli-darwin-arm64"
      sha256 "6317c64f0d85f5198c1cf0a4f6ae1102c9d2bb540246cf32779fae6ad8de4eff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5935/magpie-cli-darwin-amd64"
      sha256 "ed79ff777290b8e1ed579c74e471a9c5f5381c61105dbf76d38af5cafa770518"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5935/magpie-cli-linux-arm64"
      sha256 "c056865a5c1af03aa500bfacd5335b4353c0fad652896208854033f4a409b0a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5935/magpie-cli-linux-amd64"
      sha256 "f154a2508833b4983ab6466e48075f47e6f4f52bd25c2172edee3f2a2cd1f685"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
