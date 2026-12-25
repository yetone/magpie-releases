class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7590/magpie-cli-darwin-arm64"
      sha256 "b9b393c346f2785d543fd9e584d18f1eea789ac28495032b7937a30ace0d73d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7590/magpie-cli-darwin-amd64"
      sha256 "f58321335b5710f2a8e2e8af82aa450926d6133dde1962431d4bf9639b81ddc2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7590/magpie-cli-linux-arm64"
      sha256 "7a44ac329c3a6f12b8a8f7d4028677f74d59507c5c2c2e25908b579ed61c99c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7590/magpie-cli-linux-amd64"
      sha256 "4aa0801cb898db040f76e5cf73b837cdcb9e32ecf64f07b388d5e9fd8021123d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
