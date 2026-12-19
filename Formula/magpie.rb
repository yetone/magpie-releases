class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6757/magpie-cli-darwin-arm64"
      sha256 "0ce0a9b925f6716d1c1d8bbd79908c641edb8250e9d91e769e9967c8ef042f11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6757/magpie-cli-darwin-amd64"
      sha256 "537c8bc48be2c2af0bf574c589f13d13eaea941f64101a662d0eca4ae4e95058"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6757/magpie-cli-linux-arm64"
      sha256 "ba01d1c6225d4b5cacfc6a66eb11e79cc733c1b6044ccb4cb398140b7349c7b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6757/magpie-cli-linux-amd64"
      sha256 "c400250641b8bb51fec25ccf94da5c44d8db6b36e3c0c1968553c2b4eea9e4b9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
