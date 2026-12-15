class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6488/magpie-cli-darwin-arm64"
      sha256 "d596f3cdfc21e4bfa1415e8418e3b415b4f7adfff01d4f618bb90273bd2d909e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6488/magpie-cli-darwin-amd64"
      sha256 "ae09807bf30d81b1294e5af42d0389933549508769c03fd606b999c285a88111"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6488/magpie-cli-linux-arm64"
      sha256 "0a4811c5e0f7d64d1a13c640106fd2bc46a2c82558f5e414564f5ebaca970e65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6488/magpie-cli-linux-amd64"
      sha256 "91809d82b6e58a5fa967cd9634c6f47d9a410768ecac817b33cc94f4d8deea80"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
