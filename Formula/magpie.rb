class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5706/magpie-cli-darwin-arm64"
      sha256 "98f3e979386726ea9336e931a332940f723e2c900b0ac0945cb41a2703855829"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5706/magpie-cli-darwin-amd64"
      sha256 "fafe2eb61a821ef2aaff9e4460f1de47f89dc376c6d095588753555b6d231518"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5706/magpie-cli-linux-arm64"
      sha256 "b1ddda4775033ed500e8679a1b4b5c2c2fa3d743afa27219a2e85cfccd15576f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5706/magpie-cli-linux-amd64"
      sha256 "6c77bf0faf808df414ad87d2b87e051e31ad93d2c9c4e2d92a39b5cf6ed52aa2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
