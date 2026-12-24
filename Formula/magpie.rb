class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7533/magpie-cli-darwin-arm64"
      sha256 "4e1d9424d38a5f31efc78ae1a66b72a537ca5be2d03a839655d7a30b9aa59c3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7533/magpie-cli-darwin-amd64"
      sha256 "6e5fa8e6e365e537c637baa11dc53207f644467db607cf59a3ec63230fdbff84"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7533/magpie-cli-linux-arm64"
      sha256 "2521fa567af20aca1b8e2fd3ad19ed7591a20774a0f625dae4f316f0f884ddeb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7533/magpie-cli-linux-amd64"
      sha256 "b7bcf904737b9fceb291ba48d99fe73ceb71b2172aa92ec694698970a2caff0f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
