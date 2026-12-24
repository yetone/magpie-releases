class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7336/magpie-cli-darwin-arm64"
      sha256 "94d09a2f0fbb72aa9358ff6054580feb5942eb3b0b4802e18c00ea9d33e9be4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7336/magpie-cli-darwin-amd64"
      sha256 "092ab4359c5b5f0f985647a989409353fbdae5331cbb5710b61ce1efdcc60f25"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7336/magpie-cli-linux-arm64"
      sha256 "95dd4e1a19d2b71af1b3cd3793488675264ff6b2b11e833c5cf6f7c9c9023478"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7336/magpie-cli-linux-amd64"
      sha256 "c25fe67f02672e2f3ab2177e93eb2819f7ab255696bed7fa50820aa9a07a5af9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
