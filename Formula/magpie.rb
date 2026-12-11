class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6253/magpie-cli-darwin-arm64"
      sha256 "d5b828c0582f1de11752094d53a294176d452ced6f13bb7af2f91e5fd2dc4d47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6253/magpie-cli-darwin-amd64"
      sha256 "75dccfbf13f7c44eeef71b779f32f1898fd591fd7aff8dbcb9d70b14a6d21b84"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6253/magpie-cli-linux-arm64"
      sha256 "a64bb33ef383bc2bd996e7a9ddae4c0949d7fa55f1f100d374006e1dbed2bac3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6253/magpie-cli-linux-amd64"
      sha256 "a3ea43b777940e2cd2c51d7c0c106eba6f9b7b9e4eb592f1232cff956cd16cd3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
