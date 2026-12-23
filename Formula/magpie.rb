class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7255/magpie-cli-darwin-arm64"
      sha256 "2c68c277bea492f977e3bb0da9e4f74534141257700d0f6929b5734d16f98008"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7255/magpie-cli-darwin-amd64"
      sha256 "d9c1f78a5155bdaa435bbc0cb44f27fa11ae1e6c31013a71464e99c8dccb2213"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7255/magpie-cli-linux-arm64"
      sha256 "955b77053e3b609ae6e6ce4556e6d9b121f27102e5b6f56b1d45405d537cf3d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7255/magpie-cli-linux-amd64"
      sha256 "4fff763a5530f6b07a60590727b9d6cb4685a0c22f96367cad9d97d75caa0b55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
