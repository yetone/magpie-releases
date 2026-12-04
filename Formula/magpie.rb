class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5624/magpie-cli-darwin-arm64"
      sha256 "6bb8a1d84937e4b416575cc6816a2f197e6800a940a0b9bb3fdabc1b732bace2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5624/magpie-cli-darwin-amd64"
      sha256 "07475d252ecc99c378148f7055e1154f83c5217143bbb167941877f7ee073e74"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5624/magpie-cli-linux-arm64"
      sha256 "82a1c747f093e0e1c18f6a489f03c84fb9a5e5783fde4d630cfdfd61e7bfe9c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5624/magpie-cli-linux-amd64"
      sha256 "8d98c931394acf2e9b05a78452203400867ae635372ec988bf32074209ee5aaf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
