class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6111/magpie-cli-darwin-arm64"
      sha256 "d7ff607296f1020b2e2e1b4dac17a7e7dd88025a5f58a6616220ea7e954141d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6111/magpie-cli-darwin-amd64"
      sha256 "616f4d1d9ee799e4d42cfac00d202720f6b9fcc1dd645f75c5fa33f1b8113e8a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6111/magpie-cli-linux-arm64"
      sha256 "63e5607d974a2c3682a8561eb66d5538224ced3816ae2cefafd1bb68fc35335f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6111/magpie-cli-linux-amd64"
      sha256 "b1923d1a80250be802a8d458ade6b990b1589bde0d7537e01eb071a5e323c6b5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
