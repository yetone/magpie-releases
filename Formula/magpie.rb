class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8263/magpie-cli-darwin-arm64"
      sha256 "e66f806ec54e2ac74a98a5f6fafde6d20fb6072ad03773d4fabb910aadbadb07"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8263/magpie-cli-darwin-amd64"
      sha256 "4b213d4eabea757f21453b2ee0b8f0e80f7afa5c22fdd5b0e49267f856c9e468"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8263/magpie-cli-linux-arm64"
      sha256 "e8534d6d5be8117ab4ca4737b6923061068341e941df80d33d12330a47c39df3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8263/magpie-cli-linux-amd64"
      sha256 "d0ddf0a7f0d61c18f6dfd5fdc4802fe6269b3ec78204f87c384163b6408665f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
