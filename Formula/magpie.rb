class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8266/magpie-cli-darwin-arm64"
      sha256 "f910f9091de49b63fe302fccf1c464048d4c4032467363855aa5c138ad7ff5b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8266/magpie-cli-darwin-amd64"
      sha256 "062acc5e62a29bec92ec9448e82aa2b17d77e5d7244968d4cefa4426d7298c93"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8266/magpie-cli-linux-arm64"
      sha256 "718f0033eba3b15ce0ea6a89e7d5c815a92bfb8091a406bf21b9fefd172282e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8266/magpie-cli-linux-amd64"
      sha256 "430811a1fbeec11d60c79054d59adca06902f7b72a620230c4b9f8b7a7f3dcc8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
