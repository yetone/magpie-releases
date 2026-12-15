class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6517/magpie-cli-darwin-arm64"
      sha256 "a8098fd007f20da37cb4dc9116c41de759857c9ff070e2b96ec8a8867489ac87"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6517/magpie-cli-darwin-amd64"
      sha256 "5eb32718c99c42a806f5feb83ac6dc3a40880549c4ed04e4a07449a0c06f97f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6517/magpie-cli-linux-arm64"
      sha256 "1692b600e29b7c7ab23a635ffb6a824cebe4baf5a72fd823dbf50472f4a6f86e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6517/magpie-cli-linux-amd64"
      sha256 "3e09db2a4e1ec3cc943b88a6c3d017ea7cb22416b0e1583670f46e9caeeb7f06"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
