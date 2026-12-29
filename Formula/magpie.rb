class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8024/magpie-cli-darwin-arm64"
      sha256 "0572e02c923370c43a114531b0745ed36e285d8d6b145bb66738024891e177fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8024/magpie-cli-darwin-amd64"
      sha256 "afe91b4858bffc0635250a5c5e8014ef2fb8600778b0d27992eabf74283c7138"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8024/magpie-cli-linux-arm64"
      sha256 "9f0aacad6af8fefc20fe0b050533c90283289a55bff3304aa079f4c28c2eac37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8024/magpie-cli-linux-amd64"
      sha256 "54575a953f3ee6167c5dffdb473699bf543d3810b68222f8d51e9495f9caf81a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
