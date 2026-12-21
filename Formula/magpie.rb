class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7004/magpie-cli-darwin-arm64"
      sha256 "b607906c39ee53eba1f80ad201494e272cf3f9e0a3514e7fcd82cfa78bb01cd0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7004/magpie-cli-darwin-amd64"
      sha256 "a2185540318fffdc42c44bf20b3269273a2c369b39b11e17bca378c58cb68d44"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7004/magpie-cli-linux-arm64"
      sha256 "b473e5c2ed46d4b59c9331ce1abb46572444d8b11d2bf7102768f483d4982738"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7004/magpie-cli-linux-amd64"
      sha256 "906ea101e6ce60d313cffb99cbed18c65962c24351b3a060ccf649c449d09dc0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
