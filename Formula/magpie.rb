class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5355/magpie-cli-darwin-arm64"
      sha256 "e47e9360c2ed0b08ff8ff272c2ecc903674ba0067e0f43201e8f00d553a67239"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5355/magpie-cli-darwin-amd64"
      sha256 "52dedb3c044a6ae6da7e08a064875dea3bd01f02b65d0695cc657776b658a3c4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5355/magpie-cli-linux-arm64"
      sha256 "6e4dca542b7ca95c00f0bc79bd101906cf55e5bb230c606947d773c27d715e87"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5355/magpie-cli-linux-amd64"
      sha256 "3b4621a24c434498d1f9c3d04d1681276b26a7eca9404dec75f1e9c7ccb60cec"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
