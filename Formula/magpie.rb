class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6934/magpie-cli-darwin-arm64"
      sha256 "dd98bb2c56a506fe2df39eccf5d1c671a9496be2bfe7baf55820f34e7f3b930a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6934/magpie-cli-darwin-amd64"
      sha256 "0146ca68e63d952d2fd000df60e4fd83bb02bf03c2d5ffd51999f1cac9a8535c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6934/magpie-cli-linux-arm64"
      sha256 "3209b350f73ac5a72727014679ce16bd2d7d1f1d2d5b3969fbd217fb28b8d45c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6934/magpie-cli-linux-amd64"
      sha256 "c74e3dfb3b81e1a33e4b80c0a74a7ea64b970ad858bb94e2c515aa4c7ab45e69"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
