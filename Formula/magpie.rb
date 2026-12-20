class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6931/magpie-cli-darwin-arm64"
      sha256 "3abf15ce339445a9fc0562fad4a12bb1f161c037bc22bfc7bf10d00a998777cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6931/magpie-cli-darwin-amd64"
      sha256 "5b54956d6f3344b4b60257fa339fb856795977fffee6e9ab7ed00f396d76012a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6931/magpie-cli-linux-arm64"
      sha256 "7d97e4f7cfc27636c178a6146353b94d0b77f5607fcf87fc8383372254aabf17"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6931/magpie-cli-linux-amd64"
      sha256 "3825442066e0567f83e28db94acc29986c0274df37b2db8b122ba740acbc9f57"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
