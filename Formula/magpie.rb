class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6873/magpie-cli-darwin-arm64"
      sha256 "76b24e3048e9e5b89ddcaefbad9df18e9aa8191cd7698abd3f7c573beca11df3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6873/magpie-cli-darwin-amd64"
      sha256 "15efc29767a22ed21143c9e663840abfcb6b503da5415794ad1e6a34f7406d1e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6873/magpie-cli-linux-arm64"
      sha256 "c1209a4a4f26b01723b204c9ba91ee0d9f18cb99236ca47b1fe3b973fbdb8322"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6873/magpie-cli-linux-amd64"
      sha256 "4e1b8060d65a7724fc3d3011ef11043daa151a9b7b936876803a8c22785d3376"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
