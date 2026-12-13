class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6386/magpie-cli-darwin-arm64"
      sha256 "d10548e958d16261ac7cfb13a4e4713ca8c04f614dc1b415c44282185fc05e61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6386/magpie-cli-darwin-amd64"
      sha256 "dba5fed883a63283dec79934de4a815117d103a3652d5c8b7e27cc16b6386743"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6386/magpie-cli-linux-arm64"
      sha256 "08adb2dcb108f0371c3a18703f27ea1bdedc190ba29cac3c1591985abcc7b635"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6386/magpie-cli-linux-amd64"
      sha256 "32ce9042f427a79ece89c4e82380a4ff0ef99dbd5110ee13c5022839e6fdc3b5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
