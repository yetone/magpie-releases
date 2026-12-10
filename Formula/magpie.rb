class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6105/magpie-cli-darwin-arm64"
      sha256 "6dafab463b47b633637edf5225f0ea8b23f398a65f80aaed222affc04e55416f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6105/magpie-cli-darwin-amd64"
      sha256 "0ced6aa3d3580aff3f7bd70c1875e7ebcf507edd8e5708acaf1aa702c4dbc167"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6105/magpie-cli-linux-arm64"
      sha256 "d8c77336e3a7f852cad1a2c3e6ba1985428d430337fa7038226a3ad1739d176b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6105/magpie-cli-linux-amd64"
      sha256 "a8f82e1ab55068bd27b5505fd2cfde7a60d713c02fd1c728e19310ecd1cb92d1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
