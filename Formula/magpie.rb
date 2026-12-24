class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7501/magpie-cli-darwin-arm64"
      sha256 "37a1ad4ede5b11fc7d19e51ddcbde5d73b352c61110bca3315acf11dc6c399c8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7501/magpie-cli-darwin-amd64"
      sha256 "d4a06ea42b1699844bd2b41fec20b1da54b572d23e6263eb7cbe269bef35154a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7501/magpie-cli-linux-arm64"
      sha256 "60607d90745e18da01cf21ca42170966738b022346fca7c7ad3af6f94ac46cd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7501/magpie-cli-linux-amd64"
      sha256 "71f7a29f323c9c522ff43d2944f3c37788607fb2603fdf5b0d024b33e506429b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
