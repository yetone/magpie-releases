class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6666/magpie-cli-darwin-arm64"
      sha256 "77551972dbc3764d2c5af9ec6dcff8fd4f39ee8444468dab2bc12d4512ed3eff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6666/magpie-cli-darwin-amd64"
      sha256 "8ae4150561611ebfa61a377d933c2dde070f8dc9e2d526c6f00625c9c5069645"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6666/magpie-cli-linux-arm64"
      sha256 "46876c597fc8d733f41fa1a8e63cb025da76e0ba4a38d883a51adfcdc2a4cb35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6666/magpie-cli-linux-amd64"
      sha256 "b27d6b197ef3bc83336365a7a52dcbe402f16c65333de63535dbc4686746b664"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
