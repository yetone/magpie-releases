class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6113/magpie-cli-darwin-arm64"
      sha256 "db76fb6b944f069a25dfa215ee1589a31a3965b2d3240363b427efa3d64aee3f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6113/magpie-cli-darwin-amd64"
      sha256 "2bfce7fefe7acd9c6aaa92f9b30bbeb957368e604060d0ecec89ca9ccaec71e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6113/magpie-cli-linux-arm64"
      sha256 "678fe4eebda2f24f2bbab4fec75feaef35f23c4bf0aa726c2be057783c7d609c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6113/magpie-cli-linux-amd64"
      sha256 "c8823b9c377994c5f14b4d276a5ada2a8bdc771268e252762d42a108c61cab27"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
