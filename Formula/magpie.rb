class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5062/magpie-cli-darwin-arm64"
      sha256 "03234061f0b6c6777769c0e03cf0e061df155286bf2d8a7eafae6739fa9ac1bc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5062/magpie-cli-darwin-amd64"
      sha256 "8bb532e1ca4704db4e6a361a1ee696f715cb386310d3559f4e4bf2ef8b18bd48"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5062/magpie-cli-linux-arm64"
      sha256 "ae2a615839d2e846ea55ef5eb16e199395355c609061e3ccb5ef673e4b89c9a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5062/magpie-cli-linux-amd64"
      sha256 "a91733f226f2a52d04deb5d399ced3da06a2a2dc5bf4c9378171410f05399780"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
