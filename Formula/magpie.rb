class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5544/magpie-cli-darwin-arm64"
      sha256 "abf8b002d67706f4f515ca97146b41f0ce189d2d8209b20c4f92e4fff4a1dd2f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5544/magpie-cli-darwin-amd64"
      sha256 "f6c460732ce4a369dd4ae73ed615a400338f9bd7bae59faa3957098e486303f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5544/magpie-cli-linux-arm64"
      sha256 "4944490e52a6a8fcca30d9d8c39f3745d5450a605ab6ee8e9ab239d0b195f33f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5544/magpie-cli-linux-amd64"
      sha256 "e62572f2d2709c1e6ae0a031632a45ddc7b6251f5cd4092bb4174c3c3740d672"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
