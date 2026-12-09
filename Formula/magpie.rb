class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6042/magpie-cli-darwin-arm64"
      sha256 "c808d4baeffc30eaa003bec168ea8f8e2cce348f5aae3839163e9543d954312f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6042/magpie-cli-darwin-amd64"
      sha256 "406e13ac618a81b79040d144ca77ec68a10595558fc1069c114b407a93a21de0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6042/magpie-cli-linux-arm64"
      sha256 "d780705ac74eb2c77bc1d410cfaf4cbef3389c0fb558ce3218766fa75670de1d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6042/magpie-cli-linux-amd64"
      sha256 "641558b4aeb4652e215f227dac67af966e66b82d333bfa5c5a0899e239b045f0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
