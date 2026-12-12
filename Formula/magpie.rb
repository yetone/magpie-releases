class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6270/magpie-cli-darwin-arm64"
      sha256 "94ea57c0a30880b98c3c852e9aa7cdee43d4c2adf203a8248571b4d94bd2e102"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6270/magpie-cli-darwin-amd64"
      sha256 "71ef6a06f92cf84f0f4fda7a44e29f43e7a5c5540e2fe141d509ce89d91badfa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6270/magpie-cli-linux-arm64"
      sha256 "0fda4e4d9efb31b5c9959c3a2d1c72a1c431f7d071222149ae80c48aabcd8470"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6270/magpie-cli-linux-amd64"
      sha256 "b181db4eda2bdcc63dc6443991d818c05598940e483b014fbb3f6bb092ee6522"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
