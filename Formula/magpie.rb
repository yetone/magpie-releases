class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7442/magpie-cli-darwin-arm64"
      sha256 "c6dafc8076a857e6cb43bdfd9a2e2deecc015c3f47d208e73f80c4ad0c2d5cd6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7442/magpie-cli-darwin-amd64"
      sha256 "6021cbe8dcf50dcde11defdb9b9cb733487d12e2cefbd189fc69753a7e16dafa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7442/magpie-cli-linux-arm64"
      sha256 "ce64413d9ea372fd113465a90a7ab9ad76d16432448c77cf58b7e39fc8d471d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7442/magpie-cli-linux-amd64"
      sha256 "163fa342fd2c8d6d13ee296a445bc91ae12b0860cd0e5aa32c4d1790c76ee5df"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
