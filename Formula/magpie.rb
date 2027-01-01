class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8217/magpie-cli-darwin-arm64"
      sha256 "4c0007a1ec6e6f73d62fbff3ca3a873500413b4e38d88fe0b7b1dfd360a25e4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8217/magpie-cli-darwin-amd64"
      sha256 "7c78e3dee61c00544a920408a14b4ee8e535529c4c03009bb63a77fe477f84e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8217/magpie-cli-linux-arm64"
      sha256 "41d77eb9a24909c1aea30f3d1a01e031613bec5b3e6e2f73d3845bd0609c4ce4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8217/magpie-cli-linux-amd64"
      sha256 "f490b473e0fe8c6fe4e65272a573fc43930889a31653bf336a446c0e75ebe400"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
