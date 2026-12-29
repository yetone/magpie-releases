class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7966/magpie-cli-darwin-arm64"
      sha256 "68d5f5cfe991f827883406b8b60a2ee70a3d5fdb9a323187655499e1d3d77f16"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7966/magpie-cli-darwin-amd64"
      sha256 "9633b7fe7864ddd4a1e8dd494fb848964f0bc64f71e7fe46370c24e1405a102d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7966/magpie-cli-linux-arm64"
      sha256 "1df5a7dbbad2b5e348aa2c085b1f263c86289100c02fde4e654d6bb9e99fb228"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7966/magpie-cli-linux-amd64"
      sha256 "7680d2940aed226673ee1d67725947369699861c3a231c6e01dd2560f2b8df7f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
