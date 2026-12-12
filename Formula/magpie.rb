class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6291/magpie-cli-darwin-arm64"
      sha256 "d6bdc6b4ea93985fb3a3abe2b92efff12f37d295f39652276f6aec77653bb38b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6291/magpie-cli-darwin-amd64"
      sha256 "e4a453ddc1f10cfea64088994f099bfb8ba096b2ac1932f60d277a738c67df37"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6291/magpie-cli-linux-arm64"
      sha256 "e7aa7a53942a70711cfa5ae697c29d3796794a5d01ed061b0ed13c783f48079a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6291/magpie-cli-linux-amd64"
      sha256 "313725b081057527d767c6bf9679d9d318c136f5871490e69c7fbccdedc5099a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
