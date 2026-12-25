class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7558/magpie-cli-darwin-arm64"
      sha256 "02d4a4f52b6aae8820de63089b7fcdb773facee3b5a49f17286dd641a4b58059"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7558/magpie-cli-darwin-amd64"
      sha256 "061263cba0f36527e51776de5a2512631e510a7b1aa6fe1e276506322ae5851d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7558/magpie-cli-linux-arm64"
      sha256 "3135c0dcd6b0a0da808c516fd1472e327e8a11d58e62d64c811a54fc843e6991"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7558/magpie-cli-linux-amd64"
      sha256 "46487205102703d1e69dc2d20a3188fdfc2c90f0449289756a585115df97395f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
