class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6910/magpie-cli-darwin-arm64"
      sha256 "1ef875e90e876dc750c52ac65c0684e3593d64a9cc2f76efd907de1008f2a7d6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6910/magpie-cli-darwin-amd64"
      sha256 "987c7838a4b61ae1edce9856d3ac744156f1f7aa618a1a5e707fc725578c3401"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6910/magpie-cli-linux-arm64"
      sha256 "8d6b2aa55a08c6c9af24216d34055b870c6075b2f30954f67e0f834dd2fb9612"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6910/magpie-cli-linux-amd64"
      sha256 "365e260a9c713eaff3ab33bd70d7f9faf881f6e65b8209626a606edcd561f963"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
