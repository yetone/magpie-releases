class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5278/magpie-cli-darwin-arm64"
      sha256 "169b44c2ff726c71186c22da6986f765577a9be3d6dbc977c45bf7e78a3c39b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5278/magpie-cli-darwin-amd64"
      sha256 "1a8fcd1b74db6d6573cb0b2a370128f351bb66c9b10fff642a386d5499e97dee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5278/magpie-cli-linux-arm64"
      sha256 "3f22715196e2290274bee1982460e8fec9b427eee88d94cf9828e183b0a883b2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5278/magpie-cli-linux-amd64"
      sha256 "7c52516e16ed269c73640e6ca01f8f885c929f0441308bb98f675610c6af7045"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
