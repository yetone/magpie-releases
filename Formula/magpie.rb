class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6295/magpie-cli-darwin-arm64"
      sha256 "7d6189f33c23b71509a66901c64310cf3b5e996672ee8fd64df85b5ad271b318"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6295/magpie-cli-darwin-amd64"
      sha256 "23928f84726fea2154f4ad617c65f84d178dd29e4b499ddc9d7001ad956eb4dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6295/magpie-cli-linux-arm64"
      sha256 "41d69f4623bffab5d867dc3259e7d4e79c7d8464b347bc90a0788a1c2e4432a4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6295/magpie-cli-linux-amd64"
      sha256 "7c2eca56f3936c237cdb0d90c697763ef2b64f3b10015735572113ef85da5d49"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
