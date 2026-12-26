class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7769/magpie-cli-darwin-arm64"
      sha256 "1f72d66b1d49efce3babc8beb4be148bdc8d76834f624696fe3873f74052d2af"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7769/magpie-cli-darwin-amd64"
      sha256 "fe75f73aadfe4ede5afb4566df427b93040c4b1565eea7c536c7c2821bf10ded"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7769/magpie-cli-linux-arm64"
      sha256 "4ff480a709253624a2ca6dcc3c66bb18008567f7bb3a750a961e5775219e4c9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7769/magpie-cli-linux-amd64"
      sha256 "aacb6bd746e278b8820f972c0ce58215310e726f64fdd4e1c5ef5c610715284c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
