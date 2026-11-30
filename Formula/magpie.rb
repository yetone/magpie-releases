class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5167/magpie-cli-darwin-arm64"
      sha256 "beab448770b4acd51d82b367da1b143cc7a5211c4f6a20e2183abd5049e9ed05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5167/magpie-cli-darwin-amd64"
      sha256 "f75b9cd2e282947bd4ae957d43283cc04ea1473c61aaa9a97316002e89e3ce33"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5167/magpie-cli-linux-arm64"
      sha256 "6ba5708983ad2d9bf069c1fb357e6901f5d0d41a1173ccaacce32aa448416307"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5167/magpie-cli-linux-amd64"
      sha256 "dad62951dd4ce8cfe2b52ae5eb61bdc00de463690834f2d0b98de7db91b27baf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
