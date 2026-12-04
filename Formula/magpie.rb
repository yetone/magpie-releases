class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5604/magpie-cli-darwin-arm64"
      sha256 "d27ca700d01f43185249922a25ef248f19ae361816a56296f7fc4a3cd475e78a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5604/magpie-cli-darwin-amd64"
      sha256 "7f54d07dec2de269ec87bb58760233b363bfc2b088f2c41039c73f8b83a6f23e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5604/magpie-cli-linux-arm64"
      sha256 "321af2c0750d1365b0d4dc60d81d049035532b1d0ec2b11ab8f16e070cc9a737"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5604/magpie-cli-linux-amd64"
      sha256 "6b2d0bea5afc9a39ff3b0e96ee6c69ff543f453141d016eb81912259e451d9f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
