class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5975/magpie-cli-darwin-arm64"
      sha256 "c6f5af8e10c4572c4650f2d92a18ec7fda45cf5318af056b02e14eb49899c274"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5975/magpie-cli-darwin-amd64"
      sha256 "8ccb4068e7f6cff024b738e19cc2d03997f765cacf7fb115d4ec009fa7019864"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5975/magpie-cli-linux-arm64"
      sha256 "62be4d938f5212335f60d2c2a9650eb481690e0c4662d42ece15cdb81b5dfb57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5975/magpie-cli-linux-amd64"
      sha256 "2cf27299392ff4ef639987d0d7d93524e672e4b6c181413302d362a2dd89f18b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
