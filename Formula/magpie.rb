class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5338/magpie-cli-darwin-arm64"
      sha256 "78275dfdfcebe0ac6bfccfe2d71f9f3e9467e60de66bbd504de1c2be93b7b7b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5338/magpie-cli-darwin-amd64"
      sha256 "bd23e9650be0351f95ec532e51112ca470b4fcb4ab4a692e64ba6435334c87de"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5338/magpie-cli-linux-arm64"
      sha256 "7a39e6d43ce85876a14b89ac99e79599388d607aef693f7978d7eade9833e930"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5338/magpie-cli-linux-amd64"
      sha256 "7e489f3e21b7a068c669e3f706f7e42b54e13b483570d46b5a152883d15f9ff8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
