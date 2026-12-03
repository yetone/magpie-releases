class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5461/magpie-cli-darwin-arm64"
      sha256 "5c298991373a5f49a3e0286ff6d07a60b04aab8abeb5dce65d12366d453f32e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5461/magpie-cli-darwin-amd64"
      sha256 "67182f92fc5ab9fb80956d0d52dec0eb76d6bfc65cf2a7156a7d7c6d7b037939"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5461/magpie-cli-linux-arm64"
      sha256 "bc398ce34bbdcb32dcde8655b71f742529d2101224ba4ec46975279a12a4d700"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5461/magpie-cli-linux-amd64"
      sha256 "02b24801d12f555f6a561a929cd57da48526f01620cf6359f316ac7c69c80901"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
