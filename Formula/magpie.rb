class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7143/magpie-cli-darwin-arm64"
      sha256 "47e0840e1ecef13414cb5fbbe83c8e4ab470161ec95751622394e876a0856f12"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7143/magpie-cli-darwin-amd64"
      sha256 "d4df297d4b48fbcc6dce26767ca475ad5387ebd81cc5fbb0755673e668437b47"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7143/magpie-cli-linux-arm64"
      sha256 "12d4034ab362cd7979210f7bf6882f3185d99fffea8d2cd3674ac53e6b0f5c00"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7143/magpie-cli-linux-amd64"
      sha256 "8165afbb6aba6c29f35f49d1f0fe1aed793a05f808257f982aa05abd0eb5363e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
