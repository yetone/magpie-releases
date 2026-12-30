class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8085/magpie-cli-darwin-arm64"
      sha256 "ae57d6fa9631f0f350ef28a5e99369f7a43abbcbf9eb78c00121d3ff33d82887"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8085/magpie-cli-darwin-amd64"
      sha256 "d1642bfc9df9b3763727c73eded055b1ba00a39d16dea013e868a113a22a598c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8085/magpie-cli-linux-arm64"
      sha256 "7737a75edc587c2e0718f7c9ce8b984ce9bb615e6d8fc8f35d11b7c954dee1ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8085/magpie-cli-linux-amd64"
      sha256 "6bb12024d95b79f72404a67c8fc5ba6819346bb16c2d25a8ed317592d308f28a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
