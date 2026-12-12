class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6301/magpie-cli-darwin-arm64"
      sha256 "fc5222cf28a8b2151ef39bbbf793a2addc0a3fbfa4dfca3bbdd56e1a77277b06"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6301/magpie-cli-darwin-amd64"
      sha256 "99e956fc7758949eba5eb2315d88061b1b7a29ad4f1d64b948d3a9a2234fda42"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6301/magpie-cli-linux-arm64"
      sha256 "87b3cd2aa0b9e65b4c9d35de829d63c879d8cbe95ab8108d8374c5480bfcf5a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6301/magpie-cli-linux-amd64"
      sha256 "ab1d19b23413554e5d350f8461cacb11a9e7b28aab4117b5530dedaef356e78d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
