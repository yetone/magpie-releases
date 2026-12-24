class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7491/magpie-cli-darwin-arm64"
      sha256 "e2d78d52e31c4120f9a668fcb529e419621e8edd9b3678e10649585c802e4798"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7491/magpie-cli-darwin-amd64"
      sha256 "a31ea6d57d8c51b961ad9caa1a1002b829e5e698522400577b215acca856c4cd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7491/magpie-cli-linux-arm64"
      sha256 "fe9a3fc1bde19a2f7908c02aca2aa7e8d7ed1c01a8d5a2ec462df1c8f399fe18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7491/magpie-cli-linux-amd64"
      sha256 "aa5c6d9bd571c087e3cdf6728c6e4a356b5689ca1e8d72785a97c1ad94ca225a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
