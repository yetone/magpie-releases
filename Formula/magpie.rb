class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7901/magpie-cli-darwin-arm64"
      sha256 "b35b40f045ed915f6a8453239a64806185776d0038d8a8dbafeacb18d50814d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7901/magpie-cli-darwin-amd64"
      sha256 "c73a0f539fbaa520923de67a5ba4caaf870596b6eb5e0d1dc09565c4ae74e354"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7901/magpie-cli-linux-arm64"
      sha256 "59e99f0b364da717ba9aa241fb36732940a78585a36983aee26582cd5f13b713"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7901/magpie-cli-linux-amd64"
      sha256 "25b20cb5b7ebe7b18fb9bb17ca5baa8c8cecef2e3a998657bb97bff1b2baca9b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
