class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7171/magpie-cli-darwin-arm64"
      sha256 "fa9a3afd29d4f63a07e4a0c1e450e9e4cb23b4b8d15678661ec8e17ef97f47d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7171/magpie-cli-darwin-amd64"
      sha256 "b7941a8e0084053e505cc08d89d19a20643afa66d1933e19768fab102b049fb6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7171/magpie-cli-linux-arm64"
      sha256 "26cb916aa0cc4252329370a3d5eb0989fff26e0db21f2f80b904f21fee840fa3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7171/magpie-cli-linux-amd64"
      sha256 "c3b986656f084b5da4a2b8a9d2fce0e9303f9f29472e872fd91ddf37ea5ef537"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
