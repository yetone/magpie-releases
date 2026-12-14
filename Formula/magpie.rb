class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6450/magpie-cli-darwin-arm64"
      sha256 "0e4dce98a1ef4d2d3975a1b19f0b1e10738ce1523557003f1a2431bf7add2302"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6450/magpie-cli-darwin-amd64"
      sha256 "8321ffd599efe509edb68b279ac32dcf677e6947f5064d390d90d7a3a6c2526b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6450/magpie-cli-linux-arm64"
      sha256 "76ed8a728ecbe3972ceea8413f00488cf7376f9abd8f8b61a011a5f82fdb932b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6450/magpie-cli-linux-amd64"
      sha256 "0a137b3b03cb6008a8acf3e23085e33783a1b17952ffaf60e60bde0602fc1beb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
