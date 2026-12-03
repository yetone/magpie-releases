class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5507/magpie-cli-darwin-arm64"
      sha256 "acf4ef3571dbeff824ccdadf03fb9d7af92394f9c558f368c04ac64874d78350"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5507/magpie-cli-darwin-amd64"
      sha256 "99cd09e4fbdecf1a658668bd4a64d4dc8ce74cd8f04b59a5f5e59a13af3a3985"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5507/magpie-cli-linux-arm64"
      sha256 "da6db0af0db061428ad73df60d13e1d2a7f50af3843005c2739133a03094b37b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5507/magpie-cli-linux-amd64"
      sha256 "df6c21fee21fc86c343924cfc2dc583c35255691eaf9431b989552ade1d780c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
