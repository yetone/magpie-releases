class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7083/magpie-cli-darwin-arm64"
      sha256 "c2c6a3bd3cab57846486cd8619b4083553ab5e4caacaefd92684b2c91ce79a88"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7083/magpie-cli-darwin-amd64"
      sha256 "635aaedc6642f64d22d5f13cab1eed715ae6d8ec3c2a126fdf7ba55e05099259"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7083/magpie-cli-linux-arm64"
      sha256 "73f8480a83131dca4e89aabfc086f9d4044e1b81f7a28ac3b813bf535d51db20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7083/magpie-cli-linux-amd64"
      sha256 "d6f9738608b8fe6412c2ae2311cc7f04eae43dec6c15513381065fabec1164c8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
