class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5133/magpie-cli-darwin-arm64"
      sha256 "b2cf9aee6dfc8bced7f956dffcbc87fd2d457d8e8aac5dd762c8f81099428857"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5133/magpie-cli-darwin-amd64"
      sha256 "9fc088305a74f9c0ea974193a98eeaf00c0e3e91375b4f615dab546a5b0b5305"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5133/magpie-cli-linux-arm64"
      sha256 "99c43f135373822fa9fa0cc020b05483ea1f2617f974ed33626655b931330947"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5133/magpie-cli-linux-amd64"
      sha256 "7723e968d3381fb81fd02a76598765fe4d7968826e4c6da068735bca528a8dbd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
