class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7826/magpie-cli-darwin-arm64"
      sha256 "378ddf8ebd5da24b921f274b19f25ac00c2df2c3e75c0a16fe59d6cb989c9f41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7826/magpie-cli-darwin-amd64"
      sha256 "0f93ff89795854c24865ad23fd3b5dcf42b1c38199db48b8b59354e9219b1322"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7826/magpie-cli-linux-arm64"
      sha256 "c36aa13bb5b2563fea42c8dd7c18f5c7cd71344256b10f6c41277befb25b21b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7826/magpie-cli-linux-amd64"
      sha256 "c3f291122baf975a3812b1e29c653f1a6dbd0a4922cf73e136aa664f5a018bfe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
