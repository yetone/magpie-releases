class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6457/magpie-cli-darwin-arm64"
      sha256 "d1f5bdc9503c1444c20ef2e6cf9a518ec084d888b4af0ae9391d034cbc4879c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6457/magpie-cli-darwin-amd64"
      sha256 "73600fb1f2bb54dacd1f28692b39e99d70b97fb9ddcb54e875afff333b7ed068"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6457/magpie-cli-linux-arm64"
      sha256 "701a58937ea6aa6f07770e4e88de66e4f944e60c50ca9c5e65b35446aa161fd5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6457/magpie-cli-linux-amd64"
      sha256 "ce6db4f176499aa6c2f9e8e252d98405f3d8acc28b0ff3326783618853083990"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
