class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6149/magpie-cli-darwin-arm64"
      sha256 "15424159cf4da2fa770fb49c9278e3a6ce2d2a9ebfa0b9364c34f7beb3d87669"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6149/magpie-cli-darwin-amd64"
      sha256 "3f6b223d5cd870bd59ba868c913838725f502073f243c6f910fbe61d03e5ba3f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6149/magpie-cli-linux-arm64"
      sha256 "bbc506cb4cb0dbefe7bb7015bd32143f195ad4f8948ec6239ab8c780e8c25d9e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6149/magpie-cli-linux-amd64"
      sha256 "de33b80d9e3b511daa0ffd9e2e5a81743036912f0e8f42ebbb6888646b2e033b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
