class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5606/magpie-cli-darwin-arm64"
      sha256 "a0b449f4fc5052bab523b1d5501fcd1d595fcbbf2eef9c4ba8bc8691634e1cde"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5606/magpie-cli-darwin-amd64"
      sha256 "bf90c789335efcfce88b880a8d3c5372936c93ffbaa11c3d9a136886b9d455e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5606/magpie-cli-linux-arm64"
      sha256 "75705820393ea092ee93ab15942d9739cce424524bd1bdf1ccafed8e444fc50c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5606/magpie-cli-linux-amd64"
      sha256 "1966fbd1301b9d76ba9ec227ec99d921b5de2e99b0266f365206d99a165d5d57"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
