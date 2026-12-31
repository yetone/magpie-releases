class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8146/magpie-cli-darwin-arm64"
      sha256 "d67c759b9b27cf0432f777921ff559180d7d14da59ac69e839c37f51881183fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8146/magpie-cli-darwin-amd64"
      sha256 "89922e3466df013d07a1bb407e201a78bf0bc0641123d2676a5f5c4e541a5a51"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8146/magpie-cli-linux-arm64"
      sha256 "410b6c889284bd3f2def14431228521015ce14516d27796d442a1e5d62992ffe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8146/magpie-cli-linux-amd64"
      sha256 "417eb5a42af357adc58e56a5275b5b2c4ee9ca4dbf719274906f0ddb97f021d0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
