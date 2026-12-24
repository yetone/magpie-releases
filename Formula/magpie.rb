class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7503/magpie-cli-darwin-arm64"
      sha256 "2ae9661e08a405f526f7be6c88585f1a12fb5aaf5d2d0636e4a293a3948c0b42"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7503/magpie-cli-darwin-amd64"
      sha256 "d0078fed5b228abd9e062b5c51a97e1d66f3d653bfbfb2ea03a6a773bbb3ab57"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7503/magpie-cli-linux-arm64"
      sha256 "c4b89f95bedbf3b19e014ea872c8cf78b0f63570d9ac4b08fee2236fa98412b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7503/magpie-cli-linux-amd64"
      sha256 "355df966f6970e31f48a11f1e0acb20ee780cfcf1ab669780a2d1e7d8e5ecb45"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
