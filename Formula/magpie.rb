class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6764/magpie-cli-darwin-arm64"
      sha256 "656fa260a9e535edfc0eb3747c26374d0394b10049632d155f1c83525eb93577"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6764/magpie-cli-darwin-amd64"
      sha256 "0755b9c58e8018533c63af1b76ff86638306070ada8d3379420a35b462450e0e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6764/magpie-cli-linux-arm64"
      sha256 "5b705cacaa3245e5b620afc0ba2014d2054774db96b9d119c2f82ba39e10083c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6764/magpie-cli-linux-amd64"
      sha256 "4f60123424f5dcbbc5318849138a173a6a709607246ecf5ffe38b0f8542b159f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
