class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7095/magpie-cli-darwin-arm64"
      sha256 "736d90a982de5e8b995755d56f27b3ff2af768dd1a999db01ed08bb1489fdf49"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7095/magpie-cli-darwin-amd64"
      sha256 "cf938304042db72d02b54115a0a9b3cf3225adb57388fbd048701391b09c41e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7095/magpie-cli-linux-arm64"
      sha256 "52b39d72ae4edb843ca09b273204f7905526646304c460898d0f7ab344e28ed9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7095/magpie-cli-linux-amd64"
      sha256 "01d89d6b1b1cfb494c6c8f7ea3caa266a7074d7ab3c5f876cdcb07b218ba9584"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
