class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6650/magpie-cli-darwin-arm64"
      sha256 "09016712bacc0027a4da1d8813d1c95624e70e7bc23c4e9b138313f5e9a40c65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6650/magpie-cli-darwin-amd64"
      sha256 "1ddff571104562755527f043d0ada39f08c892aee8b15c0ae938f35caddf6a26"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6650/magpie-cli-linux-arm64"
      sha256 "b3a0a73de52d380cce9608cb2145851486d2b9db16996d9ecc70c623b5c59070"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6650/magpie-cli-linux-amd64"
      sha256 "324962d808eb9342854bacf8ab31a3f565f166e3c441434f202272aeac3081dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
