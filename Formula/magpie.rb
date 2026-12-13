class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6411/magpie-cli-darwin-arm64"
      sha256 "43e46aaaab2ab294d49dda86883764ac53201722d819e8f31ed9707fde69b658"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6411/magpie-cli-darwin-amd64"
      sha256 "31d2379cf143ffe89484f7c613172a4728508458e51338084958c34db5212ed7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6411/magpie-cli-linux-arm64"
      sha256 "37ecda5890bd2f3db9ca427b03780155b68cf2076f442604509dcdb30690a462"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6411/magpie-cli-linux-amd64"
      sha256 "abae353d883ab1c8f8c8af547104852ad4ae4d3c8a71c823093987c510e87774"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
