class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6647/magpie-cli-darwin-arm64"
      sha256 "0576eab65a902e0fe2ce173a80225ac8aff62934b838cb6d98a6fbe052a931b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6647/magpie-cli-darwin-amd64"
      sha256 "b00bfbf4d42aaefd959079b7b241c8aa17d239ad407dc5d4831c183b59925208"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6647/magpie-cli-linux-arm64"
      sha256 "82f471a5a842ee3ab21382e686dea9ccf5cc4890585fcb3796a4eb5fbc229758"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6647/magpie-cli-linux-amd64"
      sha256 "d0618e0d0f1546bb76386fa94f5ace76374cae67519a4bd7fd3f93e3422b0a18"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
