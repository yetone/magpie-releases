class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6007/magpie-cli-darwin-arm64"
      sha256 "d90018b554bd095e4f4ee385261bb9acb40fde16f7c8b63dcad52d4d8d898529"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6007/magpie-cli-darwin-amd64"
      sha256 "328e6320cb01b594950becb43b345dbb1c069e2f3c2b1bcc409b53e2b49d9146"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6007/magpie-cli-linux-arm64"
      sha256 "8307ea3957a9a28075b0ffa58dc6a5c7b4c6a91c86ac114bd13a9fc4cb3c9298"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6007/magpie-cli-linux-amd64"
      sha256 "b73ab4b840eca163c5218bb1f688eb60eeeaae3a006e836d32484b9f30c43519"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
