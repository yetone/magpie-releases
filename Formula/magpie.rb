class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6336/magpie-cli-darwin-arm64"
      sha256 "53a6c8c6a663533c2a63457fc8f7f4efb4c3c710e0d252af8a9aeab30f678626"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6336/magpie-cli-darwin-amd64"
      sha256 "34d9816f5965446dec57d6797d43f23d447f045185f404df9308580b37cf780e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6336/magpie-cli-linux-arm64"
      sha256 "55a503baec522b8c69a75eda096944f08e519b42000dbb356cdfdddd606a7c0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6336/magpie-cli-linux-amd64"
      sha256 "0642da240c0b7d7d0e94b465e1d7eb902fd7b116f7c0c3e0e7154e91fdda075b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
