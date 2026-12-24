class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7489/magpie-cli-darwin-arm64"
      sha256 "375e2c86d955552ce44b63481627f3c01198b900a7a3a771b8f161c08d848f62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7489/magpie-cli-darwin-amd64"
      sha256 "3c115c8196f02f4b9d7288e06289785ad876a1e9f12c09fd4d8493f3d81b7a46"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7489/magpie-cli-linux-arm64"
      sha256 "66ebde739800b6bb46c4537272030e095e667fa4e24456a760370794a00f1ef5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7489/magpie-cli-linux-amd64"
      sha256 "9ce4982b2c64fe2758c23889ebe4f5edf4c7841ace968c64eebdceaaacda2fd1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
