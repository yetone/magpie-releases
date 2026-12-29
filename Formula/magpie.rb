class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8037/magpie-cli-darwin-arm64"
      sha256 "20293c643e4a9c54db3b922b887abcab8b99e6f10f77c2855e874a10f3c89a97"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8037/magpie-cli-darwin-amd64"
      sha256 "ff9b10b40cf2ea1e142302c632783c533550eef4bb5068c3f747cdf2b09b5650"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8037/magpie-cli-linux-arm64"
      sha256 "64e7b41497feb460e681b25ae2ed9c20e230a76c06333601d7cabd132472fc68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8037/magpie-cli-linux-amd64"
      sha256 "83854cd8fcfa1df4dd0797a60359eab32853eb7df059c2a1d7e56c8263faaf12"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
