class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6086/magpie-cli-darwin-arm64"
      sha256 "fced35fb0240a1eb2bc060b437c21b24ccd1d4727420d3547c350a7c61e3c3de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6086/magpie-cli-darwin-amd64"
      sha256 "aee4a733b8fe92bf017a1f75a4e4f1b79de3e93d9ca22f13bb6fade5b65b456a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6086/magpie-cli-linux-arm64"
      sha256 "ddf50b571cb66d8ca847e375998fe4bd41a465072bbbded47d6607a4ab68d27b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6086/magpie-cli-linux-amd64"
      sha256 "f7de9425a6075ca0ed7a0f3682e044a3f745f25589515b67356a733c76f4a5fa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
