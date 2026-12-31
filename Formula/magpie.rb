class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8170/magpie-cli-darwin-arm64"
      sha256 "0b468c7c442d5dd20078ae8ca73bcb3f59db2e382b6e01ff5880fbd00b61f7e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8170/magpie-cli-darwin-amd64"
      sha256 "4d3485bea2db061e679a538d3c71f374be51b6eee512ee7e4fe51b0f548e695f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8170/magpie-cli-linux-arm64"
      sha256 "8c27872c5c249b58b86a3a4f5672fd257f4d2d1f02deae6ce0bb7b178f216972"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8170/magpie-cli-linux-amd64"
      sha256 "32afd3060fdd425564e1799d050a8f7ba7f8843974d422a1139cb550d604be6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
