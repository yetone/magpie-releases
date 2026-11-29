class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5134/magpie-cli-darwin-arm64"
      sha256 "71e3d3cd1cf19406d7b617184e71adbc85170a97e8c1829f6eb38de62759d9d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5134/magpie-cli-darwin-amd64"
      sha256 "d9c99e9da258d691d5d8dda17431a998248ad0bc49a822e6d057587bf3382bdb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5134/magpie-cli-linux-arm64"
      sha256 "0bc3ca002d2ae535d901705b875e639fe0d3fdda793c9d1f977a1f1e0f4dd525"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5134/magpie-cli-linux-amd64"
      sha256 "992dff2faf93dadd3ded57ece0a7a89058c474e08bd32f373b2aa36c41400958"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
