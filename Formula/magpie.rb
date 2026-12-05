class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5693/magpie-cli-darwin-arm64"
      sha256 "c30f5b61bed88b824d7ad2adbfd29b81df1c0c4fab4647ca58e9ad712f4483fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5693/magpie-cli-darwin-amd64"
      sha256 "2c362a13952a0c841af2632cfdaf9aa6544bc8e0c59c9ed6915966cff9e5d99a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5693/magpie-cli-linux-arm64"
      sha256 "17d8101e24d4e85fe0ad1e46dc0cbbbe038f99b6e9208b11342cae33592cd367"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5693/magpie-cli-linux-amd64"
      sha256 "bad8203a65e61fde298905b9a7755c18d03587375cdb06f385f247e5651365ff"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
