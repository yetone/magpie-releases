class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6879/magpie-cli-darwin-arm64"
      sha256 "8d34c301557bc96db98dd347e753ea4940e1e4c9e3a4b05b4c3fe3548dc6116e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6879/magpie-cli-darwin-amd64"
      sha256 "e404c7fc6564423a4a091643de6dc8b7f8db6196d2981f97614500deeb5255d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6879/magpie-cli-linux-arm64"
      sha256 "f2b7f060df519826fe4a5dd355f087cf20b5b197075a1a141327e206b9eb4973"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6879/magpie-cli-linux-amd64"
      sha256 "dc0931ff034a0e7b446b9fbbf14fc41c3a82ea32ebf274262475aea75ebdbec0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
