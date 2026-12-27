class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7851/magpie-cli-darwin-arm64"
      sha256 "6be63c6a07f3e35831a5c8addcd3ebf04808c4d1381aada8879190ae264810d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7851/magpie-cli-darwin-amd64"
      sha256 "f071cf3a8ce9a7abfe1b7e92ed85c5d55e38b5acc0cdc059ff7006c57b22164f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7851/magpie-cli-linux-arm64"
      sha256 "17dafc6f847f4deab338fbd5da41ae80243325e5304bd07decc47962eba270d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7851/magpie-cli-linux-amd64"
      sha256 "f2b9499998f5c8c6a9818a359e8ac8748ac22c2892f4669957f5a2e6e8bb2638"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
