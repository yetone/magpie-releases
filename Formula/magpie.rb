class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7639/magpie-cli-darwin-arm64"
      sha256 "d69cbfc995c48da29c7ff051e00f848fb2e622bd93236f947dd8cbce999026b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7639/magpie-cli-darwin-amd64"
      sha256 "e0816a134fcab9b674ae956f51794ff4f0c5419c24b418f0ea9c777332051abf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7639/magpie-cli-linux-arm64"
      sha256 "3e880ea98bff7b82f0b1727db772441389b8c2bd4ccad1e45edb1d877e9d1efb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7639/magpie-cli-linux-amd64"
      sha256 "8dc1f80dca880b1f331e96dc9ab05e80000f37352d821aa5105df806de865400"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
