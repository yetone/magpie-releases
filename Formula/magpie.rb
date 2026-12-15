class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6579/magpie-cli-darwin-arm64"
      sha256 "4b8e0d6a8e13d3e24894adc4192b6ab0081ae8fe502ebf6a2aef501378ca86d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6579/magpie-cli-darwin-amd64"
      sha256 "2f7d72348e099580d1031116b71ac1e35076de8db087b33f9df918f15f53f307"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6579/magpie-cli-linux-arm64"
      sha256 "8ddc262abbb742716c5d3d44387b873067e88f863c567bc6d582a305b169ca6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6579/magpie-cli-linux-amd64"
      sha256 "8b9766088f60329b8260cbb661d9f9311bdd03615b203b1fd0c2f7206c2e6b9e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
