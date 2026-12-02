class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5404/magpie-cli-darwin-arm64"
      sha256 "67fab680b196bc4f6988915fa7d9a3efe54d4674ef673e55d2833322faa013fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5404/magpie-cli-darwin-amd64"
      sha256 "069ef84922b8c7d64f9e9bc1786198f5265fd8294c984c12aff79507b1927697"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5404/magpie-cli-linux-arm64"
      sha256 "469ae4ac79c2858cc20d688e279b5cf682627b27521be3da55ec80b4436c371f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5404/magpie-cli-linux-amd64"
      sha256 "88b1079ad804a1506f76b90651d3325005171f33a939db755e5e63157b941707"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
