class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6864/magpie-cli-darwin-arm64"
      sha256 "06e4d0f3fe7ac911894f1525f48161d5d530f4e08d79249047b365e50956510f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6864/magpie-cli-darwin-amd64"
      sha256 "0360fa1d7410ff2ce0e56b86ef92abf33312ca1f24378b2a7aeb48e39a795c30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6864/magpie-cli-linux-arm64"
      sha256 "afee7d2b3cdff71bd5dbd2e72b8a0ba1b68247c54d9306da4da8e8c34472985f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6864/magpie-cli-linux-amd64"
      sha256 "6a971798d4f6f0b4b322a736eb5b2edf8e0185d1895296d7ad2061571c49f70d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
