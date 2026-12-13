class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6402/magpie-cli-darwin-arm64"
      sha256 "eb055d740295fca9d7a76df0715536ed8544d6185b3b5368866630d9e72eaf86"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6402/magpie-cli-darwin-amd64"
      sha256 "8580c274ab116def809d704ea734db4d2cfbab74bb2451f3e28df83c1494c11b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6402/magpie-cli-linux-arm64"
      sha256 "34950c7932bb70b67b9cd184cb75782d8fb01d77506f8a2f008e0f1fd3fb66fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6402/magpie-cli-linux-amd64"
      sha256 "e66dc3dd9e28e485c5348f2cea8f8b2220234045385eabfb01a40460f027c55e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
