class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6924/magpie-cli-darwin-arm64"
      sha256 "d4558a5a3d11fc6fe261243e5804c97047b25322fa24f709042bd267da180d55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6924/magpie-cli-darwin-amd64"
      sha256 "fb04d1d3c5fc4ec6b3ab41ebbb0b1b1109c278896f02d24584590f7794f49405"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6924/magpie-cli-linux-arm64"
      sha256 "dba6f739437cba188099e7ba7db732b08eeb91c39c142e08fc83c2f1d7da0c33"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6924/magpie-cli-linux-amd64"
      sha256 "60148ce43bfd819117175b7d18dac2ec0d62cdc5db1f8af7157fcfdda2b31cf2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
