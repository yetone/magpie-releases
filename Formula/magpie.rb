class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5888/magpie-cli-darwin-arm64"
      sha256 "2764e3c979bbb2865de4c719e1c1297bf1a0a26b4d1d181a6abbf9cfb984d08f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5888/magpie-cli-darwin-amd64"
      sha256 "c65096b9c1cfc32660d0a4d472d4cb05409914b164d877c9b9e97bfd82f86ece"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5888/magpie-cli-linux-arm64"
      sha256 "ccb41d3aeef43034d19a6c1c938b1fe37b6ed208b04048af9affab3f67adf980"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5888/magpie-cli-linux-amd64"
      sha256 "ef78dccdb12db45d42f08b2503fc95d10ca4d4c34db6ee0fbb95f1c1bb31dd6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
