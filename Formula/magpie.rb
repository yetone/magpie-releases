class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6629/magpie-cli-darwin-arm64"
      sha256 "169fe88fd0d03b6a0d1a6a0ef5c10abb3a71a098fccb97fc06cbba71f5af8f27"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6629/magpie-cli-darwin-amd64"
      sha256 "c3012772de8e9f36e6fc31b09cc32511da5cb10b71430fc3a56e0e20723cfe0c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6629/magpie-cli-linux-arm64"
      sha256 "7d445154ccc6d931c59cca02b50dd15bf93e939b4da509a559c8511926f17687"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6629/magpie-cli-linux-amd64"
      sha256 "ad2ffb41b6cf4a9fdc8a7055448ede1fa658be3e54e0a650ed445b58ca6236a4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
