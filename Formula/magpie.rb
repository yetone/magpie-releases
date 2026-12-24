class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7406/magpie-cli-darwin-arm64"
      sha256 "8f2d58b76684660b82ea6eeb8598ff674d8cfec50e6de05de556bebb9d31e98d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7406/magpie-cli-darwin-amd64"
      sha256 "a5d57072122c3dfd99529cdfe82661232dcb1a16d081dfb466631a87c252910c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7406/magpie-cli-linux-arm64"
      sha256 "9ee5fa848592683cfe99c99477a40858cfc65df819bbeb10e593af29346da31c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7406/magpie-cli-linux-amd64"
      sha256 "00d5abd1a126882c66c2bf681a3d137b20fe4a9a5062205d136c02435c2874e1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
