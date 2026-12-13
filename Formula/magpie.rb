class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6365/magpie-cli-darwin-arm64"
      sha256 "ec7d9a6cafcd1e9cf94b6f29503b795220620a3a5d7a31c0e6bab192360ecd20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6365/magpie-cli-darwin-amd64"
      sha256 "9450cc7db69df05a026dafe177947c55ec3c0930bfbb28fe471428f200078f3f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6365/magpie-cli-linux-arm64"
      sha256 "d17d82285728586c5ff7ac12b4965d7de9be5df9ee1e4e6bc6a98b3d2a0975c0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6365/magpie-cli-linux-amd64"
      sha256 "cdf346fdb5a3c9a66edcc874300be7203a1d3f0286f77bdd2dd33166c9a100cf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
