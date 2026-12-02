class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5350/magpie-cli-darwin-arm64"
      sha256 "f999bd1fb5ec3097513f2d5e49bdb89ca950266006914534432acb4081c06ac0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5350/magpie-cli-darwin-amd64"
      sha256 "1e4f8e067771cd0e6dc1d49792e475ba5cd503e89ebf094addd97799aa41caeb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5350/magpie-cli-linux-arm64"
      sha256 "57c71e466a1d2e63d159479c82867feeede2580ee47fe61ceb1a1fea19a72d0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5350/magpie-cli-linux-amd64"
      sha256 "c8842b8f568bb9b358e7bedcc37eb31f6029954dfe92f62817d59051a087e71c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
