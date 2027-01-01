class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8225/magpie-cli-darwin-arm64"
      sha256 "3a83e33604b24198906ce8e2241cb59ba2be036800adc15b129b2eb43baad1a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8225/magpie-cli-darwin-amd64"
      sha256 "7611340e1ed541a11e1d7d17df48900af64d5dac1721ae84e44bd3fb1714a994"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8225/magpie-cli-linux-arm64"
      sha256 "e7070ce99066ca04199fbcf6c34fe0f4c2c513c6271cf65af98012839f11e7ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8225/magpie-cli-linux-amd64"
      sha256 "906f6cd3aab3d3715ba7f180fbe704523ea1acc07ff6f176949729db6cf1f25a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
