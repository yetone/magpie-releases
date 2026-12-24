class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7475/magpie-cli-darwin-arm64"
      sha256 "8b73b3dcbe7bffe1b2e073c13d857916cc5765e9a66dc7c718d84ae75bd147ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7475/magpie-cli-darwin-amd64"
      sha256 "2018b0bd6b7e9d90b3022ba4b007d3d36e09bb07cc55d7d65709710424a6e13e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7475/magpie-cli-linux-arm64"
      sha256 "aa11dfd151b2241129dee94c4de62ecae754fd453f646d052ddabab6c5b3a8fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7475/magpie-cli-linux-amd64"
      sha256 "787ad8dda43df395e1723893188b67eac54ca16ae4095facd49d0ee464ee1d47"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
