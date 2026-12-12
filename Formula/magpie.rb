class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6334/magpie-cli-darwin-arm64"
      sha256 "43be6dc9b58012ae0731bd42fbd2e500bb1866647ebd9cf733a26d52ff08a02f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6334/magpie-cli-darwin-amd64"
      sha256 "475f9d3485558b6f0a378c067d7346f14b317aea07537aa79a88dbf7ce826373"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6334/magpie-cli-linux-arm64"
      sha256 "86a9ddf1036096a3f73834cacb0bed376f8644f1ba3a24464f00b4c3c8946d09"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6334/magpie-cli-linux-amd64"
      sha256 "2150acf263de9390b857911ec63f371fec160cb6c9c134eb1ef289c40311dc99"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
