class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5478/magpie-cli-darwin-arm64"
      sha256 "f06e1a9e850affa7cbdc08ec8e7053493806a8fc915f87054fbb50d73638f176"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5478/magpie-cli-darwin-amd64"
      sha256 "6576de838674c24067a8d1d961e10be65a08e9f3bf223ab49554c23d9b857cb4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5478/magpie-cli-linux-arm64"
      sha256 "5ddb6ea5ac2a6f45533553a4e52388feebd94d0a2adaf4f2ecae55b38002f68c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5478/magpie-cli-linux-amd64"
      sha256 "a4b48d95a8215cbb23eb995afabcee63059bec78001c677ab81b4eea9c57e9d5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
