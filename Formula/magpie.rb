class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6638/magpie-cli-darwin-arm64"
      sha256 "2411ca966fe100c19e99d162584447c39c4b17606118d41440a2f456705d6067"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6638/magpie-cli-darwin-amd64"
      sha256 "42fcd84932aa75349126208a115a37ae7866de0288fb38214fe7d6dde7c35a87"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6638/magpie-cli-linux-arm64"
      sha256 "e98300f6e0af25cc54b19579b6f09d1b1cf687f416e836415183f125b35e021e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6638/magpie-cli-linux-amd64"
      sha256 "daad0a33e0e06301449294a06b94242e60127699924793ab02f6b9b2944b9cee"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
