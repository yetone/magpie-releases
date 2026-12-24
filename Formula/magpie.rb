class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7492/magpie-cli-darwin-arm64"
      sha256 "95a8d9827a97114eefe8d60bb24b6599ab77116839308a2d5b30f34ee406a8ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7492/magpie-cli-darwin-amd64"
      sha256 "b86588576f245a6b7fb0edbf5d96d8edc02b5cb776825b3453b7b241160c4bd0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7492/magpie-cli-linux-arm64"
      sha256 "265a7600d1f0c4e196b47a45da6048932a3d695262fa4196d3dfa600148efc2a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7492/magpie-cli-linux-amd64"
      sha256 "b4c88ffa7252eb3064415e1dcfec930c71d982d1c61f172d35ff18fc14fa65f7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
