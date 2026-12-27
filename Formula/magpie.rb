class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7864/magpie-cli-darwin-arm64"
      sha256 "334fd43c019f8908512a457ac4019e7a8bc53644f82cf6c387bdf89c89e6892e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7864/magpie-cli-darwin-amd64"
      sha256 "6bb4e11a8325ab2463b756deeeb4b0ee4269692b9bc919c486632718e655efa2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7864/magpie-cli-linux-arm64"
      sha256 "3e2185b4a5e10e364aec97bd9a95b373a212db4b4faeeaf3deb050815b7d502d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7864/magpie-cli-linux-amd64"
      sha256 "78b5527e9c0bfcb31863a9b53d66af0ce14ca1200fe90df45376f30aaf033d90"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
