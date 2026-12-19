class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6787/magpie-cli-darwin-arm64"
      sha256 "4725f59d3af4fe44080154dabe78cc7ce46617aba3bfa9301da37a56ec363cc3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6787/magpie-cli-darwin-amd64"
      sha256 "4e4e6fe432536b768de0a0667a338ea95604609ee50198e95927785463c003b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6787/magpie-cli-linux-arm64"
      sha256 "f1647f6ee41ac4ade675cc5a1eca6f61dc95731313413c621e6d6758bdb753b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6787/magpie-cli-linux-amd64"
      sha256 "e051aff4ee17d4db29065d9d0b0edeaa0c284014b3415b4468efc02d8ab7cfd8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
