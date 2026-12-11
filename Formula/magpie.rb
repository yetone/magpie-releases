class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6184/magpie-cli-darwin-arm64"
      sha256 "02c329afdcce4580b6625c84c3ae5eb960fa48cd7661dc911edb2d9b6c2b45c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6184/magpie-cli-darwin-amd64"
      sha256 "3745aaa661f433a6e6e798cfd23444ec8c9891b329e87e0216b6a9e2dc806cf1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6184/magpie-cli-linux-arm64"
      sha256 "0763b4b5d02b1c760a7b6ebe549c8437a414119145ffb6439450302b4f00e59d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6184/magpie-cli-linux-amd64"
      sha256 "c86b2f448a9a49f7a1e9cf0354662b7091cc4456d4a244656dabce265331c6d8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
