class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7433/magpie-cli-darwin-arm64"
      sha256 "acfddd2b2e6520bc7681fbbb929200a6e8dd763a7d02750f33c659057c4bce16"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7433/magpie-cli-darwin-amd64"
      sha256 "c58a19ef40e03d7480ec1bf32a3bb2950bd89d517a16ca72ec578bcd2345c22f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7433/magpie-cli-linux-arm64"
      sha256 "413bd899a097a21232e60c644c46b97bd22811f16a3069c937b7f3399615981f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7433/magpie-cli-linux-amd64"
      sha256 "2b6f2b10c2b06da24f04689b2ea424c8ef568b526014f6cafc8eb0638f7e4b35"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
