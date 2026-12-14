class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6474/magpie-cli-darwin-arm64"
      sha256 "7a6d4ebec352c160f4eac3d0d2a3aa5aea8a06a4e532c40e6cfc60d541e69926"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6474/magpie-cli-darwin-amd64"
      sha256 "566929ec3d9366012553d8544811d0a6560e92e357d81231e0f5c64febdcd372"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6474/magpie-cli-linux-arm64"
      sha256 "b1cbe9eec0ace9cbe0d58b4dcdf7eb3809a2ffe6c18d92577fb76105ba5dec25"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6474/magpie-cli-linux-amd64"
      sha256 "60b3cb2c2b9821e0ec89836ad769f70846b85e91e330ab696281e79a99e1770b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
