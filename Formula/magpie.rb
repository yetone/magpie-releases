class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6436/magpie-cli-darwin-arm64"
      sha256 "d9df6503c04e3a07a8368c57559b489bedc4a8c5d697106a640e64480210ee33"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6436/magpie-cli-darwin-amd64"
      sha256 "56829753d3466ade220f08d1ae08a4f1ab46527ccf222ebb46281a343be8f860"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6436/magpie-cli-linux-arm64"
      sha256 "17ff560d2feb3b6d544872d519a68e875f7e3839a33fae13c6391ea341c8da0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6436/magpie-cli-linux-amd64"
      sha256 "1e4eabcc70f983f0da908f1ee22127a0e51bd21c4798acf916bfb9c2288179ee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
