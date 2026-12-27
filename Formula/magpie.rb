class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7873/magpie-cli-darwin-arm64"
      sha256 "52309be1a9b6daa1f0146d37f7532b871cc633f32bc58e228800e113c8ef474f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7873/magpie-cli-darwin-amd64"
      sha256 "e46c9faadec9f789ab90222142f219d335544b1dba986f8fae3bb123e9627a84"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7873/magpie-cli-linux-arm64"
      sha256 "fd082c5a3e8065658ae63b26d60cb3b1753e7628dfe60865072ea7ac2e69d026"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7873/magpie-cli-linux-amd64"
      sha256 "1daa9f1de914e9b17eccbc2c06c584e39e98a641eeb95ef418842eeb3ce8c3f6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
