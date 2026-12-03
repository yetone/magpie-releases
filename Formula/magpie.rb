class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5543/magpie-cli-darwin-arm64"
      sha256 "c4f327a9ac3c7db8cb491747b5c0e206c6523a049d1ca1d96a3690a1fc6327e9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5543/magpie-cli-darwin-amd64"
      sha256 "21f1b7320bd099cbb50975055c60fab18e3bc7fa8e1ec25bd6660d37ecc83d94"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5543/magpie-cli-linux-arm64"
      sha256 "8f55e5f8f38cf5dbc77cd6070b667ff5e6a0a68a26d654e70e99e644bfe8ffd7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5543/magpie-cli-linux-amd64"
      sha256 "5e0de6ac01897eab18ec5839983e97aac7902619891d83125bbc3e2905be1700"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
