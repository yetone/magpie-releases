class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7417/magpie-cli-darwin-arm64"
      sha256 "b74a47aab910ceeecdcd4da840342a6d158883939c23b103140a5acae9b96011"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7417/magpie-cli-darwin-amd64"
      sha256 "b667d5e4312e77693448a4b0843112421bf4a486cc250accdd067719b920a8e6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7417/magpie-cli-linux-arm64"
      sha256 "0b796dda51679570d10cee989d98d32ab0c477e1e1945ece071527a3f7ca0196"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7417/magpie-cli-linux-amd64"
      sha256 "0e6e26a183c403f82846dcf66ed9163fdb9ef559efa08f1a10c6dbb73a02021d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
