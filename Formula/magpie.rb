class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8173/magpie-cli-darwin-arm64"
      sha256 "4643c700f229e29ad39a181f446ab65238b360fa0d381970a9d38f1a74d7c4a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8173/magpie-cli-darwin-amd64"
      sha256 "39ef1acd572dac400601ff088c7e410c79e1ef665e8dbe93ff230813d047b76e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8173/magpie-cli-linux-arm64"
      sha256 "0c089d83efe8e92f3dc2245a3785832cde599c40b188343b2dc9259f15302ee9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8173/magpie-cli-linux-amd64"
      sha256 "62723924115bca68c5d518cf46ed825d6c6f1fcda077d8dee51e3ce9bab40f34"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
