class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5203/magpie-cli-darwin-arm64"
      sha256 "7c1487fdafa96704717f50294c71cb447dce5804c87d136d7b861ce98c6e6736"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5203/magpie-cli-darwin-amd64"
      sha256 "77ec922289c13debd8de2618616f4653c4b68160f92fac3dd6d2c7849936e9d0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5203/magpie-cli-linux-arm64"
      sha256 "5d46a5bc605f19f7a3c686bdff38f30eb0e2af9254af59fc74a62e17e27cfb3b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5203/magpie-cli-linux-amd64"
      sha256 "8caf260ac7d99450b0b1ebe0633cb2f342d3e633019c7b5cb249c1d12bb46e7e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
