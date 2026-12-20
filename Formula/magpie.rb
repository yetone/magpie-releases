class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6863/magpie-cli-darwin-arm64"
      sha256 "3ec7837459f4f67c3db1add64da5fe1b631d0521037fd4f520c1450da4190343"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6863/magpie-cli-darwin-amd64"
      sha256 "53274dcdbf1453238caba2590ecc50ed5cd8da15ecb92259dc75cd2b56537dbf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6863/magpie-cli-linux-arm64"
      sha256 "6483ca8ebc37e18cfac28b24b7a80a6f1ade52016fdf6ae67aeb537eaf699ef7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6863/magpie-cli-linux-amd64"
      sha256 "e5c8e10c317bf722111135bcd7078e202e14e973add5f9d0728688993bb55245"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
