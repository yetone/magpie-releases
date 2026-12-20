class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6894/magpie-cli-darwin-arm64"
      sha256 "ba435a4c330a34716df755f9213e04d68a947e75535f0454c10a9c7b7fa2ced0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6894/magpie-cli-darwin-amd64"
      sha256 "19089b79f51d59babff3463d825da8183a7bacc3b7bddfeaf64622767a9c3cff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6894/magpie-cli-linux-arm64"
      sha256 "18460aa572074cdb2ceeb3efafa38c5c5cd783757b7361bd3bd0c9056f82a6ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6894/magpie-cli-linux-amd64"
      sha256 "d2fabc1eb8f762697fc117be790d7b1908dee334a87e10e2ff033d20526de3ed"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
