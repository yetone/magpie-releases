class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6770/magpie-cli-darwin-arm64"
      sha256 "285bc7112cc8cd6eea6a4c60594b4ad33e361bac00dca5118d9a4126524f3e61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6770/magpie-cli-darwin-amd64"
      sha256 "fe5e03c8056e06d8017b5f1a182725e81da7925a4e7d4253443e6832816552e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6770/magpie-cli-linux-arm64"
      sha256 "282820eb1dbe34146d7c0ba5439082cac18ceb40255f1e8883ad6d621dc9ae8a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6770/magpie-cli-linux-amd64"
      sha256 "c8ea799bbf35463acd558989a62fd9e3c5f7abce9e72b893704cc0fca0147216"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
