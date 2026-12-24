class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7393/magpie-cli-darwin-arm64"
      sha256 "7b7edbb4378ed897eba0cb0018eea99d2433a0b716653d365a206b7c66d51362"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7393/magpie-cli-darwin-amd64"
      sha256 "ec1ccd33e27c227c923b348624dad44cf93d79eff2585f7a6d2dd3e743db0cb5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7393/magpie-cli-linux-arm64"
      sha256 "bbaac6a3a18b21ab18a5e3620368f969a3de626b125f74be1224e25ed0d850ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7393/magpie-cli-linux-amd64"
      sha256 "12d1a4da1e958fdc1cdd9d95896fd18efb4de657bfe536a627a96b35e316ca63"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
