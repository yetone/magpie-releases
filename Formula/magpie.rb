class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8171/magpie-cli-darwin-arm64"
      sha256 "7c3cc94ffe7d29cf58b3208142233a37a387d1036514c4c5436cd80d162880bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8171/magpie-cli-darwin-amd64"
      sha256 "840035dc8be773c5f630c91550598dbc9d36186f3d85d4537f6a5e3a8a67d3af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8171/magpie-cli-linux-arm64"
      sha256 "9ac52b94a3c399e409e4f6a8fc1c99719b8c18214289cafc223569fe949030ea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8171/magpie-cli-linux-amd64"
      sha256 "2e15197f2d84141c8a1bcc6c2c2a71a6555aa0be260ece5fdd6476c6d3f57b5b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
