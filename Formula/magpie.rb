class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6639/magpie-cli-darwin-arm64"
      sha256 "e5433b0bd45edae9c1604e5b6c41da512e214a85e3c5d1df495c7edffba3f2a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6639/magpie-cli-darwin-amd64"
      sha256 "11a00bad87fc05ebfeedbb1fb617387d01eec137a682e87b3153a84ddf1934e8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6639/magpie-cli-linux-arm64"
      sha256 "ac1effea7b33883104fdaf4ce75ecbd1841e93e9474b84396ba4ee34e163995a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6639/magpie-cli-linux-amd64"
      sha256 "1f3c797bf1f60ecb723a5882490a06059471de0231f4f0eb4584e80d12e2dbdb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
