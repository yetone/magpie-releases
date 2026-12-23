class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7239/magpie-cli-darwin-arm64"
      sha256 "462400cf45cc464d6cbe053506e7b9972ed8482657adf9b9f5ed4d172ac321b9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7239/magpie-cli-darwin-amd64"
      sha256 "d0c901e41b5a1216800850a5279c05e141d7c7ebe4ac6595f2acfd4a277a98a0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7239/magpie-cli-linux-arm64"
      sha256 "d5976c276a4d121569312c4a4ef928ee03eb6b15f3a847e90744e7a9b8f765cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7239/magpie-cli-linux-amd64"
      sha256 "ba850dae7bd7e08467613189fb0c7530519de61438b037c0979dada534268f8f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
