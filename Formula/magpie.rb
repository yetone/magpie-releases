class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5376/magpie-cli-darwin-arm64"
      sha256 "ec23651434889539eb38bed1e1ae17ad9917b45b9c0b8030930f1a60f17a2ad8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5376/magpie-cli-darwin-amd64"
      sha256 "99f9095d651309f9bb9a3029a0f7389e8725ada8f80f876277c257c333043a26"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5376/magpie-cli-linux-arm64"
      sha256 "e16e53390fd85f2ff907b8962c35e70564d416068ac051b3f6b2146fbc98392d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5376/magpie-cli-linux-amd64"
      sha256 "dbd9a0b1fdfac55fd36ddf891cf8db6e58a38ff0a492b981425ac8ca6b78074c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
