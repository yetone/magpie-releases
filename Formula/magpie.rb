class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6903/magpie-cli-darwin-arm64"
      sha256 "040b83bf12d81972422e9b95ecfd2015ca4113c125eebb514b8b6a8e63b1b9a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6903/magpie-cli-darwin-amd64"
      sha256 "6d876cc0a699f735fbc227a6dcb66d149ee359f1b767d2824f01e3d15ab624b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6903/magpie-cli-linux-arm64"
      sha256 "24e82b9b082ae4f6f14a9b1683cdd7fa2f31106897d621b04aaacb8703236724"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6903/magpie-cli-linux-amd64"
      sha256 "54bfb9e2c028147631a766f884ef35e7a03c526a26fd8d7f0a1574ec6def450c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
