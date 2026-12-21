class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6989/magpie-cli-darwin-arm64"
      sha256 "76718d963f24cd2271d2bf2041cef119a3f52407be851ddbd993ce66f613ac0d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6989/magpie-cli-darwin-amd64"
      sha256 "dec1c6811bf18dabcb6b80c24d8ebdb899d32abb42f68e65561ce4dd1902fd65"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6989/magpie-cli-linux-arm64"
      sha256 "25dfddc71b5ebdc4e9ec0c723222dab0757b833bbbfb890941c00b1f3ebd6610"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6989/magpie-cli-linux-amd64"
      sha256 "20c1283f593a7404e405709cddc6aa7d2a49af0e0af5e8ba88f021babd25e24b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
