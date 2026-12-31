class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8150/magpie-cli-darwin-arm64"
      sha256 "1494648055e3ef100d311022461f960ae72e444e33bf54aec50fe8e681c8e65c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8150/magpie-cli-darwin-amd64"
      sha256 "43b8f379ec2e9186887eb0fd9f621eee872b1d2d52eb824caa483aa038bffd15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8150/magpie-cli-linux-arm64"
      sha256 "4ede3b60574ce79914762269f7fc8d0bc27b3ca7d5bfb260fe9d5b718d931500"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8150/magpie-cli-linux-amd64"
      sha256 "1b8edc5be853f32d5625b39def1deb3aa85fd4d22f3c4f2cf30e84d40108da37"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
