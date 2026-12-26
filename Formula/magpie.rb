class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7728/magpie-cli-darwin-arm64"
      sha256 "e7ec38878fc465a854bc2197dc2160238e874f381f45c6d07fa9517011d9877e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7728/magpie-cli-darwin-amd64"
      sha256 "d70d04e36c37143e183027b096fbf6ac11304f3acb02948b16b4a5ef0fb1706f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7728/magpie-cli-linux-arm64"
      sha256 "2ae9cf3f5d4fe8886e5f667b3d2cb9b3da9f519f0f6c6197e0bfbbd815cdf853"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7728/magpie-cli-linux-amd64"
      sha256 "55d77b4ef0d60dd79c380e3ff28d771970e0e406df8644322edd788e2ad62a32"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
