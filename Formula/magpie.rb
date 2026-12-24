class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7521/magpie-cli-darwin-arm64"
      sha256 "afe6a7d59a77805e00cb7a435b272c0946e5671ac7e4bd64ecae010852d7dbbe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7521/magpie-cli-darwin-amd64"
      sha256 "de13d47b28ab1945108046e552c1a9bb2912b3951cf2d0dddd96f7977e995e2a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7521/magpie-cli-linux-arm64"
      sha256 "f12d3b3f6f55214bf4a6859b2c759d2284a6d92646dc847b77aa858a7f4e1039"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7521/magpie-cli-linux-amd64"
      sha256 "5dd1a54353ba3b45c0725e50d64234cec9c1952ac17fdbad7d9cd99a0835e41c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
