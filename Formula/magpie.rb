class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5909/magpie-cli-darwin-arm64"
      sha256 "4bcd559de6c88484cc24aee3dcec22fc29849db1f07be16d0deb12ec72d37493"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5909/magpie-cli-darwin-amd64"
      sha256 "e6685062ca172ebccdf3e395f88ca18f07faa2301124eeec7df3ba9814011b8a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5909/magpie-cli-linux-arm64"
      sha256 "715658d1c8cdce72be32d4e20f77650f6bd6b25332412e8e4750ea6dd394f109"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5909/magpie-cli-linux-amd64"
      sha256 "6d83f67bf6d63ffc3cea1bcefb22c3c715e6612b8b4443aa3861dfe021e9e655"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
