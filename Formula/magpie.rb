class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7382/magpie-cli-darwin-arm64"
      sha256 "9d722244b6ccaac7b1f5cf6ca6f303c6f325eb16f3880516c915656db7a3c7aa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7382/magpie-cli-darwin-amd64"
      sha256 "c1a46dc0fc9edde2961d46e192961db6994924dd85b5248a19d44be0446d8cc2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7382/magpie-cli-linux-arm64"
      sha256 "08f89179b3f216ab9d9aa67525784e838e937ab3eca5783a534f8a801215cfb1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7382/magpie-cli-linux-amd64"
      sha256 "d19eb0bdec4f20d15a1c6b7503862dbb32603cbae0281d75d30f329ff92df3ad"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
