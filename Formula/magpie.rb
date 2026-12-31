class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8107/magpie-cli-darwin-arm64"
      sha256 "67b1736aff6edf76297ac6619d69cfc54b05dc6e0da27efb68613893418cfd21"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8107/magpie-cli-darwin-amd64"
      sha256 "6181aa0119c58ef0bcc4e2f30fa06d5ddd538057029355938339f02440cd9dca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8107/magpie-cli-linux-arm64"
      sha256 "6b29e8e2eb4bef7d362b44a5855461afc72d328c0d9c108ed73754839986eb22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8107/magpie-cli-linux-amd64"
      sha256 "4f73e77fcd27eff065501b0a3bca4a30f6a599f10948ac304bb816bbbd981a2c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
