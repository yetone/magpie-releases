class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6028/magpie-cli-darwin-arm64"
      sha256 "5bb944a1aa14837a7ed560053ec34e07497a83eea9bee9900b2c469665d8d058"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6028/magpie-cli-darwin-amd64"
      sha256 "abbc16d2dde5c84f09a3e20f88c6a887cf2b27e3da994425550d19c7d7697fb0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6028/magpie-cli-linux-arm64"
      sha256 "d42d9e419b54c5a61380009e59e2886257abeabd8bb1375f6e9e63bff1df4d2c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6028/magpie-cli-linux-amd64"
      sha256 "52837202f801d30680419edef8e6cb9076c74dc9093500b814e24570b310e33c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
