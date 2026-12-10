class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6110/magpie-cli-darwin-arm64"
      sha256 "fdf6b471feba7a51f6d5835827e3b238190147bc20b3e0dfefea0feb27a2e2ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6110/magpie-cli-darwin-amd64"
      sha256 "734c342dbd022d29350c839526e6fe61452ec39cda13d2639c4065c594cb2515"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6110/magpie-cli-linux-arm64"
      sha256 "e0633d75014c679fcf8e7be3cb6214bee438e797ddbc9dc37a7deacd933bf558"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6110/magpie-cli-linux-amd64"
      sha256 "5c3be8d2e09bf66b16b589594475dce00121503468b36442e37c107231829534"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
