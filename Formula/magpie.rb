class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6795/magpie-cli-darwin-arm64"
      sha256 "78c11a614209d26781630c94a83144d78bdbd22b907371dc224c3e2470a5fa78"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6795/magpie-cli-darwin-amd64"
      sha256 "cebf105ffa3c71ffec2df3ddb5044c1e770f37e47bcdc85cae5bf7670f4319b6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6795/magpie-cli-linux-arm64"
      sha256 "b6631442e3ddef5b92e83971d96e2daa64bf91e93c62c4c4cbb17f090783ee4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6795/magpie-cli-linux-amd64"
      sha256 "d0c64f5a47359ba67a852bda9baff8d311dbdd42c51c66e7d1edea062f43d96c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
