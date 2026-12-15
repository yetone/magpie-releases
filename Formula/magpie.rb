class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6575/magpie-cli-darwin-arm64"
      sha256 "739a571becfcf1cbec84d1d91090a12c356524944e77f7559970f9ff57c02635"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6575/magpie-cli-darwin-amd64"
      sha256 "37559c0363169186863a301b02fbca8a95fde4f0d1e4147977e377d2aabe634f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6575/magpie-cli-linux-arm64"
      sha256 "b76adb83a14f528376a6305ce2bba17cef954deaa00fa5776f15d2f5a86d7c5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6575/magpie-cli-linux-amd64"
      sha256 "b0789afbefb157c01b87f0d56fece521c098acaf0a05c6614bd6c0a28138bb69"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
