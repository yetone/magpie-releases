class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7045/magpie-cli-darwin-arm64"
      sha256 "36315122991b2e24f0841f57ded045a13a6a18be36007b46696c7fde80b1bbe3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7045/magpie-cli-darwin-amd64"
      sha256 "ad3818395bd67301e7de60e0ae8b0ac89eac7ed56081b36b387ca91d2d88ba61"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7045/magpie-cli-linux-arm64"
      sha256 "06c4f9b2507444af1b5326be71e616f90dcf6554eb77d3ba2cf84d47fdcc508c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7045/magpie-cli-linux-amd64"
      sha256 "2438ebd5c062d0699a4926b02bf4108437115671cbc4269ffb94580330d7a3fc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
