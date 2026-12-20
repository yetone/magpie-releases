class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6939/magpie-cli-darwin-arm64"
      sha256 "eaee4c716e60db59d26eef8b2a5d1904490f147c3fd1597b52d6e785dd7739f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6939/magpie-cli-darwin-amd64"
      sha256 "7a26f8704d0e2838e78343f5eb570718612cbef6a52c6e2c94c22060e4beeb12"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6939/magpie-cli-linux-arm64"
      sha256 "bf6449b99dde3d5499de2c150771cf238a3993fbb3e0c959ee71215855fd52de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6939/magpie-cli-linux-amd64"
      sha256 "587fd99c41033bea491232f03990ff2cd8be386111a1c6dfe95be92d8a1702f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
