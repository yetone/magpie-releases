class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7824/magpie-cli-darwin-arm64"
      sha256 "219de7b0c7800405e315450a98912e77a6fd70be35a4422bb510af2e0ac6bb52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7824/magpie-cli-darwin-amd64"
      sha256 "7948545842da3d6fad6c3abce0db39b52f20490f16d404dd7f9f54c5a1fc4595"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7824/magpie-cli-linux-arm64"
      sha256 "2f4f991ac153a8bbe234a05348be6c9661abf1688139a4c21a78622b230d93a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7824/magpie-cli-linux-amd64"
      sha256 "b3ce56dfce8093398c3c7691453936ec982bdbfcad7e2cee02bc827cd476cbc8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
