class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6412/magpie-cli-darwin-arm64"
      sha256 "d879e952e7f4d0c88e6f267718c4a6ab6e146281b1b98893bb3945b347d2e354"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6412/magpie-cli-darwin-amd64"
      sha256 "8a32e952d609bf7dd7f229492bdfa968b927c359c409f166f4bad1bb663e1638"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6412/magpie-cli-linux-arm64"
      sha256 "987505459ee65fd3c8d0d7ae4c3362cb21a05438c2f89876bdf5cbf5f2885afd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6412/magpie-cli-linux-amd64"
      sha256 "08a920a7b5aa71e91878cf6b95b9ea02d2098e200cd196e02d985c9973f3a18e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
