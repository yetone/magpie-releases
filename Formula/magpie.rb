class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5649/magpie-cli-darwin-arm64"
      sha256 "2dcc1b6036916ef20cc81d8c6ec770afa0fe7b16d6655bc1f61ad69551477666"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5649/magpie-cli-darwin-amd64"
      sha256 "21faf8e3f4efcfbb5c3d25c0b275ec0c44a6c5cf9c513d7f7f025e9aeb68d839"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5649/magpie-cli-linux-arm64"
      sha256 "8415f77028dea844207081dc20d4d148609c26ff8c9a4f44d82c817b90c25238"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5649/magpie-cli-linux-amd64"
      sha256 "2b39fe00c98a5bf5d46835ef28d54aa8a96193de058aa184495712fbb258ac39"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
