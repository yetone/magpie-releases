class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6094/magpie-cli-darwin-arm64"
      sha256 "e9f1a90fe47bb48ee64abed41a25a6160ed8d8dc684d7bd701e834c083d55a6b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6094/magpie-cli-darwin-amd64"
      sha256 "e9eafc710106fbf8481ed527c29386556a1b38f0fbcd4db29f1ecbffd521a80e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6094/magpie-cli-linux-arm64"
      sha256 "5cb60a765bfb34ab916bfbf6cd2dd293e707e4ad5ff545de5a9698b30ca1dd58"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6094/magpie-cli-linux-amd64"
      sha256 "0a7584268cc99d0ade73c6087c421c46ad8714f3f6c1800eaebe20d3314bc132"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
