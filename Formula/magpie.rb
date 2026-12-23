class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7183/magpie-cli-darwin-arm64"
      sha256 "f218d107a1c4ccceda73a7faa0a2a1722589d5ee362dc507be6f8b6ddf01b364"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7183/magpie-cli-darwin-amd64"
      sha256 "a4fbb45703524f963cdab6dd4a8cd031ef1006384e4063d24a508b37b8e41c19"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7183/magpie-cli-linux-arm64"
      sha256 "310353bf90f439e6b2d43fdf256db9fed01842ca25ac9aa0fee69257d0b40542"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7183/magpie-cli-linux-amd64"
      sha256 "d62875e7f22999a21e4ac8790a1a39aad173cd4465f778f3c464c82941d57371"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
