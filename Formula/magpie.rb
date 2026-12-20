class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6893/magpie-cli-darwin-arm64"
      sha256 "ee97ecc44cfcdf93324d5bcfde4f651b46fa4b571eacd6a17dc419d83e05da0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6893/magpie-cli-darwin-amd64"
      sha256 "dc62d0d354e1c169b711edfa8a133b4e7d447b25316a625c5595ace68fdac108"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6893/magpie-cli-linux-arm64"
      sha256 "c5bc022d9815011e1033320cbd425f2b0c6b194484a362664c46303fdcd0ce70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6893/magpie-cli-linux-amd64"
      sha256 "3e3536dddf6fb36d9a26bc37bda4adef34589db7090fddedccb8eb3589c375aa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
