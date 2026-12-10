class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6156/magpie-cli-darwin-arm64"
      sha256 "35bc350d957a8f0b6c6a19005ad4ff73dd7907650da8fa6f4bbc71850dee845e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6156/magpie-cli-darwin-amd64"
      sha256 "857b87165ba61d414de767636936174a10abe111c77d2129bb9c2aa3f9ffbb97"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6156/magpie-cli-linux-arm64"
      sha256 "7dfbc3e99c02b801b475dca197ffc16ba80e62d76bccadf06c637c6f0e8f5ab5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6156/magpie-cli-linux-amd64"
      sha256 "7b330161a95a450ccb251a67caa8c286e6f1a6f88d569e6be60f07c5cab987e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
