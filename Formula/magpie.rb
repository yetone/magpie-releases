class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8130/magpie-cli-darwin-arm64"
      sha256 "b280cf7afee0d9648cac54e654fe4ab013db29d381f2c79c486b26404fc1eebd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8130/magpie-cli-darwin-amd64"
      sha256 "68b882e28bb46c09288cf16f50e6f611a2c6ad18ead7c0c4644ef8ccc147f2e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8130/magpie-cli-linux-arm64"
      sha256 "517286559cac9e73052ee9671713fa8a5dcb0ffb35e3b53f81c27d9828922a77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8130/magpie-cli-linux-amd64"
      sha256 "62c7b4a418346e5c3f5601002d3737119927f5783c2846b8617f22e4ee4bcb61"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
