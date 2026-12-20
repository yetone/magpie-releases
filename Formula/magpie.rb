class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6972/magpie-cli-darwin-arm64"
      sha256 "bac9032a3f0ee3e01c73f4e45933ee5dd0f556a356b2f7fe7518849f4f496bad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6972/magpie-cli-darwin-amd64"
      sha256 "ca46aab6b9766c1e2712d2bce813f397aa0ac3d7c5429763149c9721b124ad0d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6972/magpie-cli-linux-arm64"
      sha256 "04dd710bbeedcf6baec7d41a93c20651dcf8f5bc0964479e2d10a4445fb17729"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6972/magpie-cli-linux-amd64"
      sha256 "44f869581e9883651fdda5820195b2de8b83eb1d7ea22ce8da3112dc334a9fd4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
