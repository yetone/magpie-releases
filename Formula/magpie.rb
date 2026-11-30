class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5151/magpie-cli-darwin-arm64"
      sha256 "4ce1d10d6bacbade5d66e016510d8c391f574bb41af3f870778834d7b97352ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5151/magpie-cli-darwin-amd64"
      sha256 "76ee05618869b0889edccc92c2cd534d64e7e098c7fc415d36f0fc0b59cc3bc9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5151/magpie-cli-linux-arm64"
      sha256 "a4b94eb6f055972561fa29cd0a7b1f7196ede31d9c188cbb8a451b08d7eb52d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5151/magpie-cli-linux-amd64"
      sha256 "424847909dd942380dce36cb93cc9cf36632bfbdbd1b5d24e80bc2af56a0e0fd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
