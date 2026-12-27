class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7827/magpie-cli-darwin-arm64"
      sha256 "0039001e7884717a8d4a978dfd72e7d5874342e5070eff921d79da2d32a3efe2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7827/magpie-cli-darwin-amd64"
      sha256 "be857fe160ad294db659b0073b951100f5c3d5727a1961e5e0cbdeee4f6770a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7827/magpie-cli-linux-arm64"
      sha256 "a841d5e66772c64fac08cf1cdbcf7a3d3f5a753e8b5163f7b20bfc627362affa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7827/magpie-cli-linux-amd64"
      sha256 "c01798e516a7747937c2786de60f71979857e17d76a054dc76fa905b6ba4ead7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
