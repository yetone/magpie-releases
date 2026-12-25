class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7681/magpie-cli-darwin-arm64"
      sha256 "2f1b279d516ec134799286de7755ed4dd1bc11215e64959e980b2aad7b32cc22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7681/magpie-cli-darwin-amd64"
      sha256 "5a1b73277778620058707cd952e3ebf7fd14db0f4b4ef1a81c85221097e19128"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7681/magpie-cli-linux-arm64"
      sha256 "795a466c896d790cfcef0a3544e30faa3f28da2dc94e17184cedb553ff8b1534"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7681/magpie-cli-linux-amd64"
      sha256 "75a808024abc9feb5b024fd56fe86b2342f158cd52c411223843e3d3385ea19f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
