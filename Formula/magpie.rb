class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8185/magpie-cli-darwin-arm64"
      sha256 "0a95a32955b4e2acb6eef716d1aae36ec3c965bce3eda484ed76f6826285ffb6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8185/magpie-cli-darwin-amd64"
      sha256 "70f2fd89686714ce4787c7044b29d01e1b713537503e205f9e65b1f7f3052778"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8185/magpie-cli-linux-arm64"
      sha256 "5e736e70a8155e0d7430f8ca5659e71c1a02557844b0652eaedc2666de9b4e7f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8185/magpie-cli-linux-amd64"
      sha256 "f863f7d212e8bf1797feafe81dd502abbc67ad2f4eeb5826a9f972b33bc11c2c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
