class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6368/magpie-cli-darwin-arm64"
      sha256 "de77ea1b0ce2e0d8417c61e0ed1a65a0b61fd8fa933c42932335c2b15926785d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6368/magpie-cli-darwin-amd64"
      sha256 "aa78613a1d7b6e90cfcb8e2d6f21026ce5d7d6f0b1d557ce9c11ef8fa8b10fa3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6368/magpie-cli-linux-arm64"
      sha256 "1e9c2b7d0430202d91c17ff22fb81156a1afe6d86d1c4e1e29b449e7885c8247"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6368/magpie-cli-linux-amd64"
      sha256 "ba9ddfaa62b1e9889129ad0c9986a391c9fbcc22b6521ec6f6fe87af85a0b364"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
