class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8026/magpie-cli-darwin-arm64"
      sha256 "ecbfc9fcccca3f6b30aa0396e2258d12aa5e40f2397907ef0dcf8f631589ea1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8026/magpie-cli-darwin-amd64"
      sha256 "2109dfe6deaf8d19b693bd3bbf5b6e1c20f2dec2baef31f3d05fca5b33097ac1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8026/magpie-cli-linux-arm64"
      sha256 "a0e2884e8d575bc9df3279b0c33a92781cd6028ec6e2cbd0f77ea59f70d44e4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8026/magpie-cli-linux-amd64"
      sha256 "3c5e612391382ae4b98477d7f78d368adcc61736a3591f385db9744cb99d02ef"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
