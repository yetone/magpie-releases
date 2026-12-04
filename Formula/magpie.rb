class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5680/magpie-cli-darwin-arm64"
      sha256 "4adc699ab0a19f501a3309fdee4241eb46fcf5a1bc3a3f232e17231b3c5a1a71"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5680/magpie-cli-darwin-amd64"
      sha256 "8269a7b4f36d1f55483d10b95386c8fb14a61f06e314d11080add247adb9aa76"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5680/magpie-cli-linux-arm64"
      sha256 "40e82c2a99408ba044751b8edb7fd57c0cea940d662ffe19d60bc3c4cacecf9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5680/magpie-cli-linux-amd64"
      sha256 "021096148ff8fd5802a54b5330b4143621d2a9dd8a4e0c2121d897937b0571b1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
