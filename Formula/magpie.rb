class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6010/magpie-cli-darwin-arm64"
      sha256 "90ed79b1f1d34d8b075b60c19c84df2ee5cba9cdcdea183fe867eb01f5ad3199"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6010/magpie-cli-darwin-amd64"
      sha256 "731e21f610e61be3070f849c8a28b3580d8a20b309c7540e3c9e4d7e322a29e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6010/magpie-cli-linux-arm64"
      sha256 "4f384c4ceb60dc9302fb73d7d406cc78eae7b1779a66573cd9e3bf3dd7ba5f70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6010/magpie-cli-linux-amd64"
      sha256 "8405f5764a4650eecef0019e8bcd29cda0efb81ea22297dd99c4637ae8c6b12e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
