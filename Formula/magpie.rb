class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6519/magpie-cli-darwin-arm64"
      sha256 "8bfdb546b686dcc62e3a19387c5c058c5e1f725896fb527821067bce8ef7b558"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6519/magpie-cli-darwin-amd64"
      sha256 "49f12c676c18b51b5266f22ff09026d77698f623004c8d2fadffdf48dfec5936"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6519/magpie-cli-linux-arm64"
      sha256 "0df6d114305cab3203fe5da41672c4d4662ff399cb33cdddfa3bf08f20373013"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6519/magpie-cli-linux-amd64"
      sha256 "6afd637c7322c90acca8cf141185cbcc359decb1056ad64948a43887f3fc04eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
