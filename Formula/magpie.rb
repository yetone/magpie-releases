class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6215/magpie-cli-darwin-arm64"
      sha256 "7dfc1dbf0e3e61a2b8cc9f25f1c6d0307e06d1af9993a4fc95c35ddd3e747f43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6215/magpie-cli-darwin-amd64"
      sha256 "d9406878bb8e534252d099d5fed03edb526093640b9c39058a1d3cd165f351a3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6215/magpie-cli-linux-arm64"
      sha256 "95c9294678b42cfe06c4f20744ff00ae988b47b7bf559acab6476c99a54fe2e6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6215/magpie-cli-linux-amd64"
      sha256 "31626dd37da09b04a41c9938b09eabfe4e4754615783a4e7f347c64c185fc6d4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
