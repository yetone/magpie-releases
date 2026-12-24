class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7326/magpie-cli-darwin-arm64"
      sha256 "67597f49e897fa754e35ded3095c63f73de28d1d9269eb3f78951e96b6af07d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7326/magpie-cli-darwin-amd64"
      sha256 "d3c4def82f7ca9d8a5a81774cedb5ff80a2fe7d3485ef33336f8e8dcafb5b434"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7326/magpie-cli-linux-arm64"
      sha256 "2139e0606b9b1b29848136c52f541e0959b974da04555adb90acc1688ca405b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7326/magpie-cli-linux-amd64"
      sha256 "83e4e937041f5574bf0d96ae9825dd356e2f7f23d38062055b65248e6b9cdf36"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
