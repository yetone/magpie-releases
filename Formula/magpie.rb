class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5248/magpie-cli-darwin-arm64"
      sha256 "f37543f8449f596917eaacfb9a5a1a9c0e4b471a6f3ab97a50c6b39a01cb1da2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5248/magpie-cli-darwin-amd64"
      sha256 "962163ed471a4b2cf0dbd5ccd3979de1e66a61d0becbd7af011f8a37aa41f614"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5248/magpie-cli-linux-arm64"
      sha256 "db36c8b09b79951c1fdc25bcdfd78f1f150566bc46d4d2f4cf5f5bd8cb342032"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5248/magpie-cli-linux-amd64"
      sha256 "607f833a77f1b32c9d974187b27ec6ba9fa6bb692161d166b2e329bd35c05412"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
