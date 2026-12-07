class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5902/magpie-cli-darwin-arm64"
      sha256 "acd4926c4e4dd60cf9e0de82d69b1a6edc5185ee67056eb2a73197ac5b44450c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5902/magpie-cli-darwin-amd64"
      sha256 "cda8a2e8e1cf7e1dcc22c96024bea23915d88f872703bc292f5ddc9e66ade1d7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5902/magpie-cli-linux-arm64"
      sha256 "32b09c1dd9706c36f1ed90e30ae195130639485d4257ef7f4b625026691fb0db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5902/magpie-cli-linux-amd64"
      sha256 "96ba90fda762b968226d7f37bbd7dea6a2860ed38dedc6061265a47522dc2f47"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
