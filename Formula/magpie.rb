class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6612/magpie-cli-darwin-arm64"
      sha256 "17f892fb68732aeeb95c7a38f0ebab827ffe3cc117005dc839cfee4a4213bcb5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6612/magpie-cli-darwin-amd64"
      sha256 "85c034f16cbc14bf73fcc8c8a43ed5371f083b2c6d77f820b7b43f69fb68c371"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6612/magpie-cli-linux-arm64"
      sha256 "2a4a1fcf6fc068d248ae1a0989c7179bee03b71b356730e0a796e6c12f2b3202"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6612/magpie-cli-linux-amd64"
      sha256 "cba643464c8055b40be157a152d70268dee7dc82d324111243172c5cc2c452d9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
