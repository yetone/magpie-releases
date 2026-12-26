class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7796/magpie-cli-darwin-arm64"
      sha256 "18444dbf17d09e57c9b03abe4161c3af69ddf9862de246cc933217ba41469027"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7796/magpie-cli-darwin-amd64"
      sha256 "e1569ce45cd414389664d3f6fd078cbb70f2deb3c61c9662f4d2cfd8763ebd78"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7796/magpie-cli-linux-arm64"
      sha256 "554c31d293a2d6414232f85613a1f97f654ed1bc3c644380af7848533b6789ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7796/magpie-cli-linux-amd64"
      sha256 "eef788d4099fc1ff7670e4c9697c4b3065aa125608dacc115dc4738e62bf7d4f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
