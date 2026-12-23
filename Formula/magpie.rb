class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7177/magpie-cli-darwin-arm64"
      sha256 "a2c45168a414fa6ead8441774b6446970a00e4f5ad6fd699b536b531ea2dc428"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7177/magpie-cli-darwin-amd64"
      sha256 "189e73e83310fcf84116d3c90e5a9e278e9bff37d079b904a7254d941b870f8f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7177/magpie-cli-linux-arm64"
      sha256 "9c2b8c5d4cfa67ba570b737cdc84ca22424ab0b2496a5a70ca8f6c83c5c02630"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7177/magpie-cli-linux-amd64"
      sha256 "e9e0d37357c09aaa57e421b2038145773365fb659f595ca2252a6cd0dfc8b6c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
