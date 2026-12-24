class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7411/magpie-cli-darwin-arm64"
      sha256 "a5b1f36f79c941e5ecec265c0827fc012755d2e452cdd516619c852875530d26"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7411/magpie-cli-darwin-amd64"
      sha256 "9cff5d9facd1362a4212fae04e5cb9ca246731e9ac5a825d55a0e1d239cd2dc0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7411/magpie-cli-linux-arm64"
      sha256 "c8cbc26164cd5fabbb51e5583267c3cc9de051bf5cefac8296e0afef7f5206e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7411/magpie-cli-linux-amd64"
      sha256 "43ae94a96aac0fdf404ee7087f28d8d2c4eaea1a8f8fde99b12c1d06330e3fdb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
