class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6805/magpie-cli-darwin-arm64"
      sha256 "0d41d58b88e83614f95c2b49ecd36828dd876238c11e7406bafadd00eeaf34e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6805/magpie-cli-darwin-amd64"
      sha256 "5439f8bf4ca048d80daa767b2984ce05590485504af96ea453076efe49523b6a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6805/magpie-cli-linux-arm64"
      sha256 "30e2db3ace85e2c4892afebe10632f853784e44491523754c06e03c2a7a9f812"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6805/magpie-cli-linux-amd64"
      sha256 "ea1afe4fa4e82124a955d00e13c291110199efaaee69003c69c1503fe7b4b10b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
