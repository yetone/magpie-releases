class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7339/magpie-cli-darwin-arm64"
      sha256 "e6f1ed308160b042789ac205e496ed2c5d101c0628eca0a8e4e7863f3e7a2c66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7339/magpie-cli-darwin-amd64"
      sha256 "98f2c223279db5638c2f447d2185e9c33908bed74b152ae685a506bb6c0176ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7339/magpie-cli-linux-arm64"
      sha256 "8480b632923ea931bc923795682f1b4d6b6755baf7be5b7ba8d2bc54b2627508"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7339/magpie-cli-linux-amd64"
      sha256 "0985955e7d44f44a435ad33fe0aaa979901d4a6d9d256bc4dbb43c3a6dfcc31c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
