class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5760/magpie-cli-darwin-arm64"
      sha256 "994ddd51474eb9a5f45f80de5aa4bee57734c7d8c9630095e05273904671ced7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5760/magpie-cli-darwin-amd64"
      sha256 "aca8a16f2d799d717c3bcd634bb42490782763246ae3d27220256465c1eb5a7d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5760/magpie-cli-linux-arm64"
      sha256 "82129bbe0bb08a199047d84bc9682c196d26c91ff7ea9be519dc09634f6ff8db"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5760/magpie-cli-linux-amd64"
      sha256 "a02d99f65030cc614d500b5023c49b37a68a91113f59c58b1c1bf4c5a4260caa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
