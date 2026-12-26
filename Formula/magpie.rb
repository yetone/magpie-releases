class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7774/magpie-cli-darwin-arm64"
      sha256 "0ae666ab3587ef3530d55d14eb4df33c41354777a58f9cd126f082cb61aa2879"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7774/magpie-cli-darwin-amd64"
      sha256 "dec3e7234944c56442926911e400257d6cf497693aa4fe2a55469712dab574de"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7774/magpie-cli-linux-arm64"
      sha256 "0d1a846036cd5686a08aa423f8ca4c79fb68d20521695886e8d408c37d636c3c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7774/magpie-cli-linux-amd64"
      sha256 "683733afc91f28513b8153e415bd11f7fce935e8552e18f542d29b6ffd4a08c1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
