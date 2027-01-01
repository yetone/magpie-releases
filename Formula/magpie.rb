class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8229/magpie-cli-darwin-arm64"
      sha256 "7f30d409da3180d78cbee546f18f74bcd3f4f713bf1ac15d4384026c610d4eb8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8229/magpie-cli-darwin-amd64"
      sha256 "78239e3d3e48fcb706f66e0ae815cd38338a4e6522b00f662012ce97f719a599"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8229/magpie-cli-linux-arm64"
      sha256 "e54e5dcfa5cd1bdef99340714fd7ece99a3e831097b6b8b3e2bcf647a246a758"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8229/magpie-cli-linux-amd64"
      sha256 "3f587cf1f042cc47e82089cbad304d8569e0a3db36dcd9a7aaa2961b3011e99f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
