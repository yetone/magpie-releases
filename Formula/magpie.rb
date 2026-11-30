class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5205/magpie-cli-darwin-arm64"
      sha256 "b8e9eb9151098bd40b690f8947682a58a6de4d4e99d935af4de22da30ea10c6f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5205/magpie-cli-darwin-amd64"
      sha256 "3655476ee44a09adaf55cc24080e2b278a9b13f595aa3767ff6e259954cc4188"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5205/magpie-cli-linux-arm64"
      sha256 "3e23e06f18f52b2cb9bc91c31340704cf89b8400ed0a90c2eb4616ba37dbb15d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5205/magpie-cli-linux-amd64"
      sha256 "34e097324bc962755484ea02632faabe72a97d853692d36a80fc457d6d82fe8e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
