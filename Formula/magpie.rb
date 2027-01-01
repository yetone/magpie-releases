class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8215/magpie-cli-darwin-arm64"
      sha256 "25252b98e152cd880e65a1ffaac26ffe4c5ca28d6cb7c7f09f80b2a31cc574f4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8215/magpie-cli-darwin-amd64"
      sha256 "14ee766170eeaa0b7103a57d737cd40c15a82f246d088c8ee60284de02a28a94"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8215/magpie-cli-linux-arm64"
      sha256 "b55839b3c842933736b4e28fbdc5d823dec89005d78f0da287bcb22af32b4e21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8215/magpie-cli-linux-amd64"
      sha256 "149a25fb3bb01532bb1ef50659b24f30259e0ebef3c01f1366b93e31948bd305"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
