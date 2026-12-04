class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5608/magpie-cli-darwin-arm64"
      sha256 "a8e65d31b8c5dcd25988295b8e7ce57eb375cb5f8151bb54c0542194e81850fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5608/magpie-cli-darwin-amd64"
      sha256 "065b5077f9982662d77b201517cb3cd037c086f96f87aa42ab87315784b9c9d6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5608/magpie-cli-linux-arm64"
      sha256 "e986f5958c45f92cecb9156cf1ba6b3fd2f85ddafad72900140e0136183a4af9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5608/magpie-cli-linux-amd64"
      sha256 "f043ba8d041fac294d7e1a46440ae6285863dcf967a21601b8eb2a685eb5c5f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
