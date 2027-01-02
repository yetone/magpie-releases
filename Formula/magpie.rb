class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8251/magpie-cli-darwin-arm64"
      sha256 "fce1f32336d912b0f6627c58c82578359302d966a4e0f8e521ba193ff867c303"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8251/magpie-cli-darwin-amd64"
      sha256 "f44069f933c6f4ef1b50df254009b82feafdd4b4df51257b9ce61ca4809d8e80"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8251/magpie-cli-linux-arm64"
      sha256 "a431dfb351be166083915f7d6d0a28f9ac2f4b80e8c44200012bda26ffc9a097"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8251/magpie-cli-linux-amd64"
      sha256 "956c52ea1e0a6799718bc6a0b355716b853b5d5ed24acc4b9949165728b374f0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
