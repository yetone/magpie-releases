class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6995/magpie-cli-darwin-arm64"
      sha256 "3bc9f88c87e5b5f63a0d73c04c553adf7eb9f9a9f2d8e301e5b3af754f220f0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6995/magpie-cli-darwin-amd64"
      sha256 "c5501d7b4d4236d4a13b452f213f56c6bce8d618de87a0f5b56298130e620625"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6995/magpie-cli-linux-arm64"
      sha256 "95200166b5ccdd5a84253b78d1f3fc77bf72d7bb954a0860ebddb3945a5df47f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6995/magpie-cli-linux-amd64"
      sha256 "309b825e94053b03dd06dde4314d263838ae96a83f19be933b5550b9623da418"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
