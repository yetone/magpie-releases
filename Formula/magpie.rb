class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6580/magpie-cli-darwin-arm64"
      sha256 "7f6fc965379942206d530c29b991c8836f4a26ffc51309e76d40d339ba6eeb24"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6580/magpie-cli-darwin-amd64"
      sha256 "3c8fd6908544a302bcfe7a08730bc0f7e4f324fcd42ff35e7a8789cbf6de0579"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6580/magpie-cli-linux-arm64"
      sha256 "452a746f9301b049cf33cb8c281148253f218824d3b4d27572e1b2f31a19781d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6580/magpie-cli-linux-amd64"
      sha256 "d4157b61d2c004e2359722959faa4ad80aeefac5dd4f92e0c6f4c04b01bcf41b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
