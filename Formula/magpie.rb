class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5487/magpie-cli-darwin-arm64"
      sha256 "f430ad30d3fe9d62951319c48f80c167dd056785d0608b03e1510dbf16db6d4c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5487/magpie-cli-darwin-amd64"
      sha256 "bb18fc5734f57fc8262b6045bca3b32edf54e69e4faececf4326217462873612"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5487/magpie-cli-linux-arm64"
      sha256 "6cded52357b23dcb0f225f2dcc19f724e162143371530392717d0b6ccdbcc5a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5487/magpie-cli-linux-amd64"
      sha256 "f6393df89cef93b500536cc201631ba040664fe3b1350db27bdc6234df04164d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
