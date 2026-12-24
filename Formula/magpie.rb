class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7462/magpie-cli-darwin-arm64"
      sha256 "fd74ba5ac448f15671b0c57db16910087277001f40baf68ec958e7949a9a1fba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7462/magpie-cli-darwin-amd64"
      sha256 "56ec50ece90e8e430d72cb72d303c88d4e9348fb90a20b26cdda3704233dd2a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7462/magpie-cli-linux-arm64"
      sha256 "a9e164b9c08af9ce43c8ae6c68c35e767b1ff3b5ff39da338f9d588db951c949"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7462/magpie-cli-linux-amd64"
      sha256 "2be00ba57aea8d8f2b9aebbe0db002cad722600d58f2d2bc71c2192e729f1268"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
