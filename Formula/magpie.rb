class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7721/magpie-cli-darwin-arm64"
      sha256 "2d49f5fc2c077c8736c2085999e34e556386571e7270f871257b7ec6ff9dd668"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7721/magpie-cli-darwin-amd64"
      sha256 "51fe856b474d5f59363cc3ad4a3eca1f45b14190da504172cdc3826c9951f6b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7721/magpie-cli-linux-arm64"
      sha256 "00e3c5339b8ff06ddd32069e8a0ba49081e6fd9631bfd82dc703dba4e25cfe47"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7721/magpie-cli-linux-amd64"
      sha256 "c6696f45d2c103eade62e0deba604537d82a6df17a691f4ddd5f5fba4c8cf077"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
