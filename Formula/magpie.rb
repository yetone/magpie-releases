class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8161/magpie-cli-darwin-arm64"
      sha256 "f8fa962c6e2a9fe278c0ce1c2cf2440ceea3170af4b643130b6427680ce0f08a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8161/magpie-cli-darwin-amd64"
      sha256 "c605be4b53fb8a431e26862197ca5f093c2c1a63e96a4432584a8ecc41a1b5c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8161/magpie-cli-linux-arm64"
      sha256 "f3bf31feefc9bd66a058e8029c35e61d6e9679b59bfaf05515dc89e269c7aefc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8161/magpie-cli-linux-amd64"
      sha256 "ece04c31101760d02bb7952ccb92d1400023b375307cefba6ff517702b0889e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
