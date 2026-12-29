class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7975/magpie-cli-darwin-arm64"
      sha256 "f7f4b1811b646ae563070a3096642742d2aa2db8be5eb08bab6e0aa6415e18b0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7975/magpie-cli-darwin-amd64"
      sha256 "4b745e697064be917f7c089b4efd340e926ce8a9401058b256d59b2a66eb4315"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7975/magpie-cli-linux-arm64"
      sha256 "546805b54b51ecb2049c1d2e62ce145e928df0746bc043c015f169d8fd3f633a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7975/magpie-cli-linux-amd64"
      sha256 "d7f143bb1dda5941db35b32ab285c64fdbba97e9fd429df150a9c7c099ad2fdd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
