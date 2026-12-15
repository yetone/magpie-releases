class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6584/magpie-cli-darwin-arm64"
      sha256 "9671319640255bf8a07d03bcca7edaaa2bd4878472dd4b40bc2fec344c91e61e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6584/magpie-cli-darwin-amd64"
      sha256 "95b42fa56ef65ca6e72ae539380655f5b4e1176c27e15a35a251fbbca252ac15"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6584/magpie-cli-linux-arm64"
      sha256 "8206c511f887551754ee18be68a24683c638eec17f45f97230cebedde2c35298"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6584/magpie-cli-linux-amd64"
      sha256 "e358f8a5f9118f5f4c126c5504ab70f91183c3f99d2734bdf35272a189df1d2f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
