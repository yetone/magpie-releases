class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6838/magpie-cli-darwin-arm64"
      sha256 "1a8d2a0b4eedc5cdb06923e276b58a02020c9c9af628ab920f09dc1b840cb3fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6838/magpie-cli-darwin-amd64"
      sha256 "28a988a52210c5323173e1a98c4b6befac00b40595a5147f9b8f78b71e363796"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6838/magpie-cli-linux-arm64"
      sha256 "84c160cd50d4c239a20551984a9df876da595ca67e77d2dd9792abc2533c68a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6838/magpie-cli-linux-amd64"
      sha256 "115569c3729e1f7c266069cd1537621c481e9bc1f3934161e0d96e645a13c630"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
