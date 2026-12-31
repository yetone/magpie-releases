class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8144/magpie-cli-darwin-arm64"
      sha256 "bac976c556f541d42cf818001b2b34838119ec59c3e0b4c9a07862484f2ed9ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8144/magpie-cli-darwin-amd64"
      sha256 "571a303c077eef8bfaf247a54f0caaee3290c16276b4860056b5e339c01390b8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8144/magpie-cli-linux-arm64"
      sha256 "8736d18bb46f605e714fedc28c15f9ec5d3c7ab696f1d8f90f311227ec07da44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8144/magpie-cli-linux-amd64"
      sha256 "2a0bdd740b5a45174ff922c99ce78a6a72d1e086b03e5d690df7bce9fdb97ea9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
