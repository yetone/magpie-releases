class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7905/magpie-cli-darwin-arm64"
      sha256 "eb4d0a3dc9bd7aeeaff8500346407ff197340d5584e5b10a3d485a5820f3f959"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7905/magpie-cli-darwin-amd64"
      sha256 "56136e32d1d5c00399607cace34ff6ebfd668f236ee8235e57893e9b974669ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7905/magpie-cli-linux-arm64"
      sha256 "388d219b6a8089c10f2cd7e463d7a4ff9e34d78d4074257ed895544b7257b0dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7905/magpie-cli-linux-amd64"
      sha256 "d55f5d987b10b0f60e0e792d514c37950f21cd6b7ce750e1a1f2a102e02dffc3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
