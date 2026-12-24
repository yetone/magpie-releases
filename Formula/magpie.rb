class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7518/magpie-cli-darwin-arm64"
      sha256 "9ebb35d75da72fc4579905060fce546d3e83f4955d21b75b978f7397216c01a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7518/magpie-cli-darwin-amd64"
      sha256 "50089f3e71af52715b0aa863e95cb78c5b5b2c8725c6d4f19e5c1c25608146d6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7518/magpie-cli-linux-arm64"
      sha256 "d64f8d7ff98dfbd1434d62585b6fc3b27223ca88dd4ed1246e24b78cbc3ddcca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7518/magpie-cli-linux-amd64"
      sha256 "81da5907230d4c97383a4db23c6a2ec4c1750336a7e1cb68d0212a465bcb232b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
