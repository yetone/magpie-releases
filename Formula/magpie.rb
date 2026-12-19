class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6794/magpie-cli-darwin-arm64"
      sha256 "0c1e11bccdaf6c7eab77bc9694b541c98b0d6cafa1a27fe682b61cc70e6bb761"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6794/magpie-cli-darwin-amd64"
      sha256 "5ce8fa964082f3f553e5e90519a08211a051256736a86c8582b07f7ce38242f1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6794/magpie-cli-linux-arm64"
      sha256 "6d161cd0a839e0fd0befb6ee8675743d8e21553ffe7fc84ab58a7cca1dfab05d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6794/magpie-cli-linux-amd64"
      sha256 "63db03b3f9e905ffb14c1c7cc1aefd5b6849a35e743abc2339f25d033e2b1ef7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
