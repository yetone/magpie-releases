class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7309/magpie-cli-darwin-arm64"
      sha256 "7d21bd02baa198dfcfb0097955bb074c5f084587594802eb1aa28f2006c0a5a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7309/magpie-cli-darwin-amd64"
      sha256 "32c819003e681d43d6e3cadd80e73da61acbe803bbe4ea5b386785f6c4e3c226"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7309/magpie-cli-linux-arm64"
      sha256 "e6bec38e128aaeef243c3217d89d3bc5f87e2c46b5f88e525ce88d29a4dc9488"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7309/magpie-cli-linux-amd64"
      sha256 "a8c525d6cc62421a654fcf879e7693788e9426bcab0c147c803cbc2e8f990ba1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
