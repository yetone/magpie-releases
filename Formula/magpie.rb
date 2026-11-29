class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5069/magpie-cli-darwin-arm64"
      sha256 "066d6499e017323ae774788fa5dfd0f712e509610392d2d3f2023a88d156f217"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5069/magpie-cli-darwin-amd64"
      sha256 "bc74e6ef51953f47c5aa3170fbeccac185669e52b7da7970f7b25c5f9edef239"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5069/magpie-cli-linux-arm64"
      sha256 "ee8b26293ea175fedad6cb91253bd6978cb50bd40f721a816c9b9976d6a98d18"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5069/magpie-cli-linux-amd64"
      sha256 "48731e50c32030f8023a6aa2d6a7b2799d20c7d9ec49daf9cf0f63acaadc7f57"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
