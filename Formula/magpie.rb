class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6539/magpie-cli-darwin-arm64"
      sha256 "c05acde821dbe4080b9f48a6d136a11556cd351d67c7fb72e8fc516833a9f85c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6539/magpie-cli-darwin-amd64"
      sha256 "3c52d4f8b576b7aab29fb262f44668f88d6e4c0b0aab418d384eaf5ee5996599"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6539/magpie-cli-linux-arm64"
      sha256 "895a91a28bed9d1bdcc236f8ae8a7528a49d3f3b1562c4062de5c210fe49637a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6539/magpie-cli-linux-amd64"
      sha256 "3c320c8129f943f59803922720629b96b13f212061b0c8c2e3056be082780414"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
