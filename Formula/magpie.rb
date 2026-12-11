class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6208/magpie-cli-darwin-arm64"
      sha256 "099e308fbcf7559a8b5fae0e86d029690beb055a3f78661123b6bb63d1a7f0f2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6208/magpie-cli-darwin-amd64"
      sha256 "7b713c0980313c7167bc5a38584d3c5070d17e8f96c2d4830a4fccdaa97224c4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6208/magpie-cli-linux-arm64"
      sha256 "9c5cf5ea56a94b9a7e360808dcf90a1ee2ad6fbeebe9a36be01c0c309599a8b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6208/magpie-cli-linux-amd64"
      sha256 "aeb40f975ef404d56e8346f17d2388dcd8e354da6650559a0026c4c4319dab74"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
