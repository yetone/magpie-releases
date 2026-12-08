class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5929/magpie-cli-darwin-arm64"
      sha256 "a0f8e713771199f526065a892c420b349d0f89ab3be7bf820acdd0262384f5d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5929/magpie-cli-darwin-amd64"
      sha256 "e5d4d851c9256f710519a7fb0382d06e856dca81d87c7b4782e92c5ea4214b4e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5929/magpie-cli-linux-arm64"
      sha256 "91ea433bad61ffd6ec8eea626ee98f6431b173383da225227d4d23480f1e8561"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5929/magpie-cli-linux-amd64"
      sha256 "523cec62f141b00e1e231dda326fc60498216e04ef137c0f225553c898204302"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
