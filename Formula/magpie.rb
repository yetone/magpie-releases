class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8081/magpie-cli-darwin-arm64"
      sha256 "7687850fff6e12a8d7a3333e24a154faf5e6f9ca27412d5454582a418c865614"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8081/magpie-cli-darwin-amd64"
      sha256 "0d71c93ea2a6d7bd60d6ed00af2e7c966ece7b89e5096cd03c1d5507b21b7668"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8081/magpie-cli-linux-arm64"
      sha256 "8243109763cbb9d69e02bc7a0492552aaaf59022383b10a9e292253b4cb368fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8081/magpie-cli-linux-amd64"
      sha256 "e0d524917040f4f11583f401115841b7e5e4d3466112b14c6caf13381f5ee610"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
