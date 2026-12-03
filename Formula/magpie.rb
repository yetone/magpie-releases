class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5476/magpie-cli-darwin-arm64"
      sha256 "fa36a999267e2b367ac446361b20a1b2a20f25c28bb69bff2546290f9af69c71"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5476/magpie-cli-darwin-amd64"
      sha256 "07a79a22141c5c7dda878d8933436e1f6c8a9c57c8a4ff1ff1036c26a1cee3b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5476/magpie-cli-linux-arm64"
      sha256 "e1abc7cefc04629904521c2622f793a4e45d722b31f05a714b63b23827e02009"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5476/magpie-cli-linux-amd64"
      sha256 "174747461e757897873345ec3714bcb893e37d4afde3485244153dd2681ea3da"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
