class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7299/magpie-cli-darwin-arm64"
      sha256 "6978f27b9efa3dab3fe7fa539e06dc6a69d94b566ca7e308ceb328655702706a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7299/magpie-cli-darwin-amd64"
      sha256 "5e2d8d34ebdfbb3307436053311504a5a9c09ade474ca4e7791ca716d7155c7a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7299/magpie-cli-linux-arm64"
      sha256 "bab2785988f5016ec0d2f7a4401b7ba67930f8c5cb2026e270afb15c39d2dc69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7299/magpie-cli-linux-amd64"
      sha256 "94a31c54d9758129cbb3717d8db4f1e7b5f79dd0caed4ffff2d462555eba710d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
