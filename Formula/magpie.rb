class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6527/magpie-cli-darwin-arm64"
      sha256 "5a6625fb1914d00f0f9c7f1a982f18eedcd4be348d206a1740de30d73fcd0179"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6527/magpie-cli-darwin-amd64"
      sha256 "bd6eb1b92caef12f4c4ed07a2abe81c6293edda3ca69d80aed9c6579f92fd8b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6527/magpie-cli-linux-arm64"
      sha256 "9126c575d5bf8f74221c8e9039dd940a4d2c30911d9f8dda42c6f1db5a5a228a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6527/magpie-cli-linux-amd64"
      sha256 "082b6c2cf8353c4d0762eb03e7691c7c83efab28668dd26ec98723e5ba6fb0da"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
