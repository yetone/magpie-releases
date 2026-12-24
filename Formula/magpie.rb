class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7330/magpie-cli-darwin-arm64"
      sha256 "e53a961c24f86d971f7f40afef292f422121f825912392414cd2b29b344e2943"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7330/magpie-cli-darwin-amd64"
      sha256 "782903e3db494a89eb03e4a56be6ce933e0c13e15f6e09ca90b5daab9e6d81e7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7330/magpie-cli-linux-arm64"
      sha256 "ba395d37282eb9353e4c3912a7475c5da33d12ba723787278eafe2b05a9cae14"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7330/magpie-cli-linux-amd64"
      sha256 "2fb65e7d4037d5f7cad164e8b166e071cd17e2239dd65188630826cf2318e99f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
