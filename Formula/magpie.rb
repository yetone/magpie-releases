class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6489/magpie-cli-darwin-arm64"
      sha256 "a67bec81802e4d49ab3267dcd9485e71932e269c64182946564501d6c068adb0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6489/magpie-cli-darwin-amd64"
      sha256 "d6f8aad564a4bbe82835aaf90f72cb7d96937360a5d268e4c96b9ccf30e12ef6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6489/magpie-cli-linux-arm64"
      sha256 "8554a4a367cd618e486e5f4cc3f1bae9c574971a020761f321241e93931a4c61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6489/magpie-cli-linux-amd64"
      sha256 "0bac88ca911a770181188350c32a2db96238667ba0136cf7ac316eb4472021a0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
