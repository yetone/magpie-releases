class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5775/magpie-cli-darwin-arm64"
      sha256 "5b7d996e206993e092c3d11854090696b90c423e8a72ca16fb5f39b14902b2ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5775/magpie-cli-darwin-amd64"
      sha256 "81e8fbc86844c52956a2b01ce09f5d8ad64b5537c5bc5801790e3d88437eb92f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5775/magpie-cli-linux-arm64"
      sha256 "154fe4cf91236749d74f6aab8b0e6b7dac34c8d514a7de28d74b0347e6b9641c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5775/magpie-cli-linux-amd64"
      sha256 "376f0aa8db5572c1b0d841696ed73b0d3eb41820597cb4f77c5d48668cb2e8e4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
