class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5955/magpie-cli-darwin-arm64"
      sha256 "44437f584b3886632b7b0e50ac4f7fa7b2d84aef5a363b98a375b14751807ec5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5955/magpie-cli-darwin-amd64"
      sha256 "c60b0f3c3033253345718de95664dac4873c26ee4922bb2bce689ae3ad9e47d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5955/magpie-cli-linux-arm64"
      sha256 "baa1ea0b39eeefcdfab531d2933f4c8df6bc585ae249caedddf7ecebd7711a30"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5955/magpie-cli-linux-amd64"
      sha256 "c2e9ef70af253d098d5f4ffca032d237f1830643b1513b5478fca4f885aedd15"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
