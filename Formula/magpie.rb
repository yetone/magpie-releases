class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6455/magpie-cli-darwin-arm64"
      sha256 "ad613d4f9ee2a7f38f2c922c486d464be6ae616b7c6ed7c831b6c1700cd9c762"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6455/magpie-cli-darwin-amd64"
      sha256 "eb41310c83a1345aac4dc6ec6e1ef20e165eb7a574ff475e4626fe3aab6ac794"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6455/magpie-cli-linux-arm64"
      sha256 "f52972b0394d639d6bff837713c6ca9f7d28ef5308f7e759fb346c4b13d7bb32"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6455/magpie-cli-linux-amd64"
      sha256 "58221762364be95792570bb8f6a65c78feac622ed5b943105bff6674ae49e9fb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
