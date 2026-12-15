class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6591/magpie-cli-darwin-arm64"
      sha256 "6ea62944e7125b548b0da187c37d442e729823a9043a6fd463176991a400abf7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6591/magpie-cli-darwin-amd64"
      sha256 "530f7f2a00de57a7fb37b45b2766d36d66b94b158ff51d3b3539a6565620070f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6591/magpie-cli-linux-arm64"
      sha256 "4100bba45e2c53f9f521de473f8c8fc4f9cf60091626624616e8bd30f49fa225"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6591/magpie-cli-linux-amd64"
      sha256 "715275acd60af74a9eb2e35b7163c771ba21bcf0a9a72c86200990a0d9b6da4b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
