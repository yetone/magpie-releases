class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7486/magpie-cli-darwin-arm64"
      sha256 "474df2b298114a0f235b0a3366a785e21c00cf7b166426a4a2aedc036125f6d2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7486/magpie-cli-darwin-amd64"
      sha256 "019b786896bfcfd987b9492189aa2876cb3c6c4488aea1eaccc84a6956a11c83"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7486/magpie-cli-linux-arm64"
      sha256 "9bf345d11f2ab643e89e522a4044cfaeefa2e2e78e2b47d8e2d2635adbc9d834"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7486/magpie-cli-linux-amd64"
      sha256 "a7e3560fd51f1c66cde306874e243d32be45ff84e3cad2d1aed1a6f694a1f90f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
