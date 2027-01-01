class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8205/magpie-cli-darwin-arm64"
      sha256 "651f22ccfab6375f785009e0378e8bc0b5faa99804b27a8faac2220a0c9a15e3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8205/magpie-cli-darwin-amd64"
      sha256 "22b98402ec8cac4acace7c8b551b4d8744aba2b0d57b7c33d3f04a4d0d4e752a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8205/magpie-cli-linux-arm64"
      sha256 "c5918b7ecd55fdfcae5f96a95356904daab4983b38349e4274509aacf1cb2718"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8205/magpie-cli-linux-amd64"
      sha256 "630fe9b039d0fe7651e152aaceb4e68a2e8141db94a8104803aa8b19cd62f633"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
