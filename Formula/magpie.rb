class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7049/magpie-cli-darwin-arm64"
      sha256 "204645d1e8d06d3ab0b5a352b7aa2458cc80595ee3cfcbdf7ae4534a6f4b2ee2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7049/magpie-cli-darwin-amd64"
      sha256 "07d26cb321810a81c619b7aa7838bf0c3ce652ab03f6153d389120146b7bcb13"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7049/magpie-cli-linux-arm64"
      sha256 "7d9196d56ec63ddcb4d29889c7d0c489b12434ec944366084182751d1409b2fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7049/magpie-cli-linux-amd64"
      sha256 "1ad26b65a18e20fe4f6e51bf95857d1c428dcc4593506da737d0ce0d8bccb156"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
