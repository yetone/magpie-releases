class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5504/magpie-cli-darwin-arm64"
      sha256 "e3f6df1a398ad092e68d0398aab1d0bbc6620b09745661d24123f5cb296cbe02"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5504/magpie-cli-darwin-amd64"
      sha256 "2332e87fdf501ee7ddc6589b5f75d27095261ac5771fb4b18efaddf92f1d64f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5504/magpie-cli-linux-arm64"
      sha256 "18c37e39defcb6326a5b3060af48ef93443305504be2c56bfc76bf91b2aabc74"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5504/magpie-cli-linux-amd64"
      sha256 "ba43a92e983a7e3f618683842018351c77285be299de0af366c42bcb68fef816"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
