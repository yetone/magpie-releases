class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6623/magpie-cli-darwin-arm64"
      sha256 "49198f6f9780e18b9fc98eb13ed89b1f52fa8252adcafd1d423f7f92fdc45d96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6623/magpie-cli-darwin-amd64"
      sha256 "9d4352eeeab0fb87a377ec040d6250785bcf5249b514eccec03a90c721c167e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6623/magpie-cli-linux-arm64"
      sha256 "70206c3a1beb19beff7db28bcdff213e887bf40790c53980e73c6cc7483b405e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6623/magpie-cli-linux-amd64"
      sha256 "d59814175bc9fbb824d718074460ab2b9a0106278052bb276cd366043de56ea1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
