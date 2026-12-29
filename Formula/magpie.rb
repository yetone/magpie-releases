class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7998/magpie-cli-darwin-arm64"
      sha256 "c854045344ff2f289ffc8f1f277cfc509b505934355c6b2b8b43b3f8135c11b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7998/magpie-cli-darwin-amd64"
      sha256 "52bbb02e903e2a19fece52111ba95ad3dbeefb5a49ee86ba3de0288b880c9089"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7998/magpie-cli-linux-arm64"
      sha256 "59b991f69c42d24e7d98243bfb5c903b2af613f908b2372217769f8cae81a1e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7998/magpie-cli-linux-amd64"
      sha256 "8d7a13699e6a37f85fad6b1d026a3cec5fa0c2cff73c7f52d98483b457a101b5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
