class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5405/magpie-cli-darwin-arm64"
      sha256 "d14a29bb891655b44171c92463b7bc017417e33f8fc75beb80e6d4224e14a3b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5405/magpie-cli-darwin-amd64"
      sha256 "0bb2943ec5604cffd3b7e94c9e0f09e2f1ea423db0ec50fcc1652b4044fd79d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5405/magpie-cli-linux-arm64"
      sha256 "061610111e563750f67a73ccd3bb6d3ff66fe4c4b2d1f94b8dd9363f1284cfa5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5405/magpie-cli-linux-amd64"
      sha256 "e194e274e4b8e68d7bb05a65cc5c7cbc2939f2c9c7a65545685ceb3ef1446d83"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
