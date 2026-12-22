class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7044/magpie-cli-darwin-arm64"
      sha256 "9d22ca9d6341f2673012495b248b16ce06cc0a0177261379e3aa2c61fc3cf7ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7044/magpie-cli-darwin-amd64"
      sha256 "3186e41a1fb40ad949b9d8071ca10c122a59398f7e2df1b11247d60d6cb95f0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7044/magpie-cli-linux-arm64"
      sha256 "1f1d6be682e50753c28eff9ade00e19ab597cbd75b12a4e7a16a2d5a6df4777b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7044/magpie-cli-linux-amd64"
      sha256 "8350cfae9108ca9a27b352710c4c5c93e1db771247eabbe075afd0540e7be9f7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
