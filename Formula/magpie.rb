class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6332/magpie-cli-darwin-arm64"
      sha256 "9391476d443aa1bdc2e590264ebae9924bc7713a475e3fcd0f15670394c79379"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6332/magpie-cli-darwin-amd64"
      sha256 "5156169a4eae7732756c7c039d4c48086e9f4ed853ea25899dea7fb8001b34b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6332/magpie-cli-linux-arm64"
      sha256 "1deff73547fe01e61034a59d9bb5daebda5ee0866cc5486ea2cd9ae46e7d4564"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6332/magpie-cli-linux-amd64"
      sha256 "daf84f398f8978eb7c5425bb9aaa7390ab45815bdfb42e3de8f09cf564220268"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
