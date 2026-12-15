class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6505/magpie-cli-darwin-arm64"
      sha256 "b4cf32fbfa547e23c9d7d67477c8d5b61236c9179ee876abd73a3eb5f4e0caa3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6505/magpie-cli-darwin-amd64"
      sha256 "779d4fb3f316ef1bf50448f172bdb59a1f86287d14504efea2b0d47ea9e59be9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6505/magpie-cli-linux-arm64"
      sha256 "62a241af545acce50674e18b4cbe6885bf13ab3c341edff01d8d4caad85b834f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6505/magpie-cli-linux-amd64"
      sha256 "e6b39766ccc2ce760cc00796efe5cf5b7195503c400e53d40f7808e0f3d203f2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
