class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7111/magpie-cli-darwin-arm64"
      sha256 "fa74c8349a927ea386080c543214f75bd666c4f27eadf37b5e00a9cfffe462d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7111/magpie-cli-darwin-amd64"
      sha256 "c767b4ece6aa9c9448f500528bf525c67065d25844d6b3e52700de5f4d410222"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7111/magpie-cli-linux-arm64"
      sha256 "2f869328ba164051ddbeb1b8e036ba040c45dbe8cb9e76dafa4dd3daa1428f2b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7111/magpie-cli-linux-amd64"
      sha256 "f98184fd56cbf78bd1f4a4effdaa6924a46758c62c81979f2e6b8cd0bea958bf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
