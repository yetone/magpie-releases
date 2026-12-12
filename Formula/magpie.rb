class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6318/magpie-cli-darwin-arm64"
      sha256 "0c8cd7f8a0097d2773339f89b6dd279fe7a8ef596770b81ea430faf6edfd1be0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6318/magpie-cli-darwin-amd64"
      sha256 "92000f939fee0c8d64061b07acdb105d4973dcfcbd4cf306aea1323cf752defe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6318/magpie-cli-linux-arm64"
      sha256 "f26876a7af9057b2008a8742870e315cc920916d141fd5007903d8c249fbe123"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6318/magpie-cli-linux-amd64"
      sha256 "551fd432cf0ced9badb6e18a3cf96d33ba78b0cbc0bd032980116de265f4c29c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
