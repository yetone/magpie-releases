class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8196/magpie-cli-darwin-arm64"
      sha256 "1bd8057e7af8171673ceabd63d6d74f617dc75db7125030bd21ba76e2c9808ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8196/magpie-cli-darwin-amd64"
      sha256 "f663586db4f462204ce696c6e45ed2e84aafb730c224ca5f025e823e8411aa04"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8196/magpie-cli-linux-arm64"
      sha256 "8df010ca082a83584e59f93c1736fff155d3f6c0699c7965236c838aafa3ffea"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8196/magpie-cli-linux-amd64"
      sha256 "a3064f67244db31e21c7dbf050a7b3f1e518b92d79125215829e259b9ada2564"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
