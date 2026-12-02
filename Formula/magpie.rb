class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5371/magpie-cli-darwin-arm64"
      sha256 "ff83853fae91908054a6995d4b8d2ac1bdd5edb3c258b43aed4f6454fe87edc5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5371/magpie-cli-darwin-amd64"
      sha256 "6581226409cc52bdefaf145438013030dbbe0693c805dfc291c8edffb3ca805e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5371/magpie-cli-linux-arm64"
      sha256 "fa458feaef663c4b8503d23d28069bd6221f88349f787b2aa8a0c4caeab314a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5371/magpie-cli-linux-amd64"
      sha256 "4f418566eaf5c5f059e2bac6638577fc8d0b95701644b0a248163795a0e71033"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
