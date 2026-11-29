class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5085/magpie-cli-darwin-arm64"
      sha256 "cdaaf8561eaf5f9c759e54e14346d4631a2c8d0d31ff9b5db4f5a2b5191065a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5085/magpie-cli-darwin-amd64"
      sha256 "7277e2eb847e8c0c1d9f4647ae89799dbcf9a72ab82aadd4f9a565c9411b626b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5085/magpie-cli-linux-arm64"
      sha256 "1be332b9bb04835bfb5b96c69b296479889c347d3730174c0c59eb65383555dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5085/magpie-cli-linux-amd64"
      sha256 "f92a1512ace9d3aa3032d2f47ca91e8116cdcbe71da38f7a2803df06d33cb1ea"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
