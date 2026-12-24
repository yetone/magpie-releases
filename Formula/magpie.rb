class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7341/magpie-cli-darwin-arm64"
      sha256 "5d951b300f65034c0a3f1120b1f93ec2c02cc91eaa1a2b486e4985ed890e57e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7341/magpie-cli-darwin-amd64"
      sha256 "16a62917dbe866abf840218e34cbf75a1e1ec7ba5e95e9925dfd8321b0f50476"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7341/magpie-cli-linux-arm64"
      sha256 "8c80d11d1b65356249071eb9efefdc6503a709f717f02e345c7f36736bb3896e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7341/magpie-cli-linux-amd64"
      sha256 "cfb918c0dee6c212ba25a0c904c15fe8a91f472dd37a22d6303599db1e975661"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
