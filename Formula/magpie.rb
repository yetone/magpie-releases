class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6317/magpie-cli-darwin-arm64"
      sha256 "3d9e91f5ca8147253112c02a502046cc0d50804c0866ab96e7ff0428154ead49"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6317/magpie-cli-darwin-amd64"
      sha256 "8c9bc33a8e794cb37f439948d38c9de38d904d6ca3477a53c215e81940e2595b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6317/magpie-cli-linux-arm64"
      sha256 "dbde21124d84398850a6000e5c98e61098fec4a756c8a4e70a9accef6e31d749"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6317/magpie-cli-linux-amd64"
      sha256 "58e7e08df19748d1760d43fefcadd7d07d222280ff7c98a9ffb383f93569c5f9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
