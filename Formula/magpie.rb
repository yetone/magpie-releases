class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6046/magpie-cli-darwin-arm64"
      sha256 "c01cc15ee3c3bdd62d5e78d416686f9eb0c068b7664896a011a8701f97a6dc5d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6046/magpie-cli-darwin-amd64"
      sha256 "64480ed144af127548f37ee8cc5f451906d08a5d4f7d7d321d1b01569cf7a262"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6046/magpie-cli-linux-arm64"
      sha256 "153cfa4977c664fccc28f174b4248750b0c5ce32aea53f59babe3893311fcda8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6046/magpie-cli-linux-amd64"
      sha256 "2f28b93e3df337a3501d7971605501c4f6d72bd09929fcf3087a0d518abeb355"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
