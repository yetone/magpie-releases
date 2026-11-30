class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5181/magpie-cli-darwin-arm64"
      sha256 "f19c7045e4d2c17070dfecbc0a0a3a572f37fd42a1a4623b86a10e2217305711"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5181/magpie-cli-darwin-amd64"
      sha256 "aa08872c5915d74485537662e9cc35b21a89de36376ecb551618786ad610f0b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5181/magpie-cli-linux-arm64"
      sha256 "5bfad4389980ea853f3753768efdac55fed3c43c4625a395408a235fbc2623dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5181/magpie-cli-linux-amd64"
      sha256 "6794d7c99f18f9a494ce6dc5bf15d852b5b7d2e9f5fcc743092257b53a116447"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
