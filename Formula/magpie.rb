class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6394/magpie-cli-darwin-arm64"
      sha256 "18b82f320a60f35372ed08fe5cccab08cf981f19cc2762de527366e6347737f6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6394/magpie-cli-darwin-amd64"
      sha256 "588c011284efaa4c1e5e1352b473ab0d4657b1e3dabbf2f4f4318b5dea23311f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6394/magpie-cli-linux-arm64"
      sha256 "589ed68e3679f6969d88aab4cda4e5376754081be31e79ed22e706eb8233f8df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6394/magpie-cli-linux-amd64"
      sha256 "1f60ada35ba6e39ad5259b5043fa90eee98a2cfa4880c4205a584a8528a18c48"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
