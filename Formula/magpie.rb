class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5923/magpie-cli-darwin-arm64"
      sha256 "6f6847a8699e07753be5c62a5d1a6e7922204d2c59927c5e6ac8df21c67a527f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5923/magpie-cli-darwin-amd64"
      sha256 "603d12338e229bedcd945e010def6527a86984a1949018bde14c430f669dc479"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5923/magpie-cli-linux-arm64"
      sha256 "a8d4b84908d5e3da450b1271bd79800ab42813475b1394a7c4589dac74ba3708"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5923/magpie-cli-linux-amd64"
      sha256 "63e6d5012c9ccc05e6646eb75bc68c440fb6604c4773b2c0e4de768e307d8cbf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
