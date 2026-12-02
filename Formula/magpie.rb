class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5417/magpie-cli-darwin-arm64"
      sha256 "902d8b84a2cc5fa985583c9edb7cf685c7795da9dcb60cb60d9e99f1c9ff9e9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5417/magpie-cli-darwin-amd64"
      sha256 "51564be643c4f2c8b0c8be88a2c274761ca1bd936d985fc1d647bb8032ff149e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5417/magpie-cli-linux-arm64"
      sha256 "4aca18c52fe99267a935cdadf67f5fbde832b2be2d0f7ebd0b892e3557b272ce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5417/magpie-cli-linux-amd64"
      sha256 "9c8bffa96bc6e503169f06fb74af8b47b43d1c526e6f3cbaa18b09ecfd6d61c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
