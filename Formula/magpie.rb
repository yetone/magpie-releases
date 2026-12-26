class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7788/magpie-cli-darwin-arm64"
      sha256 "a2e0fbe379fbc13f7ab1eaaa19c38e0cc7d0ac2fc6324d1cb760b899226d4e99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7788/magpie-cli-darwin-amd64"
      sha256 "5270dc1160b9a310e9b67930c84ac54e22427eeb01facb44385a6f66b933b146"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7788/magpie-cli-linux-arm64"
      sha256 "eeb6d9f2f4aee2e504228469ee0947e1e5ecc7d14ea658c287bf6e765076e54e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7788/magpie-cli-linux-amd64"
      sha256 "0cbb7435954b8c0bd3771020c9730caa62d4ceb61f02f03cbf8166e5c17b0b05"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
