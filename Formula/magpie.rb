class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7900/magpie-cli-darwin-arm64"
      sha256 "419424e892def375f2685918235f532ededcc6d6a4cd3f5c8d14737969b6b209"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7900/magpie-cli-darwin-amd64"
      sha256 "37ff39c6beda7a82229f42447dd55c58a1d2a418e878d6fb71a54f0f8e4d0772"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7900/magpie-cli-linux-arm64"
      sha256 "f663067491bcc3597675c14171f6f56281ac412535c1b11c8c75b2db9ed34053"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7900/magpie-cli-linux-amd64"
      sha256 "069166a209d1011a6fbff946d2ac896b748983319a0c24350611372a64dd6c85"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
