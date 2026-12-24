class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7535/magpie-cli-darwin-arm64"
      sha256 "9e650c92ed28bd0c7c7a7cdd1a883894845b4be4839d08879e25160883cf3288"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7535/magpie-cli-darwin-amd64"
      sha256 "e75bdd5975afdfe473b6a1ddd0b5a35d2b5587d6f575a88a88820ee68d433829"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7535/magpie-cli-linux-arm64"
      sha256 "807c3817985fda1af037d7d821c05eb85454afd9689801b14cfed51feae1d854"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7535/magpie-cli-linux-amd64"
      sha256 "8f6b3d712c09998bd2be2420f24187c296814ac71e3f9ff9c392ca29ed4cc801"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
