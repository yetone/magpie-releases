class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5146/magpie-cli-darwin-arm64"
      sha256 "36cdcac518feae6fc04a9f81a13f8ab1d00087e1f1fc17544391981880758b9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5146/magpie-cli-darwin-amd64"
      sha256 "9517d5f8d3d99cf4a2d89649a953fe2ea6bef41f12af3c1b52e0911b43bb209a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5146/magpie-cli-linux-arm64"
      sha256 "996e0fd539b5cf186dba2cd409102229bdd6688d40efd5413f3f33bf20f44260"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5146/magpie-cli-linux-amd64"
      sha256 "7c1e9d33f18d7b51ade11dbf42905ab765b5e3b01e96164d9122151d15af2017"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
