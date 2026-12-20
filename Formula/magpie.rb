class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6949/magpie-cli-darwin-arm64"
      sha256 "498698fff788fb24cb88a8a8e3d35102ee772eaa0df793e1656836fbf458bc95"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6949/magpie-cli-darwin-amd64"
      sha256 "497b06e31d4d22316219098a607f51d22c3b6fab25abc397faa7eb42ac2b78b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6949/magpie-cli-linux-arm64"
      sha256 "d25175583ae19fb830791ab063cd3ae3ee221097567898a5d6f1a049bfb9f463"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6949/magpie-cli-linux-amd64"
      sha256 "90d1e5802833af5985d9cd1961a8351444e5dda4ca371bf40522296f6fa79f9b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
