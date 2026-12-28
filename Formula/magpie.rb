class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7928/magpie-cli-darwin-arm64"
      sha256 "5f2f64477ed05e12fbca2b0625e1938b42d643f81e39deed27f1897b0b3684bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7928/magpie-cli-darwin-amd64"
      sha256 "9e846e820a59d42afd05e3bd54c4f12d74f3b621169e40b485c33ab29a9975dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7928/magpie-cli-linux-arm64"
      sha256 "7c263e2d1cb0677a9ee9bc0c88c877ac4e6bddabc284ea7bb74781d7f4cae08e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7928/magpie-cli-linux-amd64"
      sha256 "9ab4eed5e450cb6170598181cb7d6db399f8de5ffa58f36e920643d16fbcbf9b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
