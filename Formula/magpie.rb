class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7750/magpie-cli-darwin-arm64"
      sha256 "25d2f48e9571d6b10a8f15b9d5cea77588332495e6c67dcc7319e8a3735f58b7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7750/magpie-cli-darwin-amd64"
      sha256 "789198407a637f9fc31e4f22dc65715bd4a0f41a4e0c6a9fb4c616c23ad8a1d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7750/magpie-cli-linux-arm64"
      sha256 "780ede6b30d39e655cef3306db0c0d188fe7ede54a48c1b5fb8fccf4f43955ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7750/magpie-cli-linux-amd64"
      sha256 "41acbb61349cbbe117ad086e3c97f08518b471f681f22db884375f0f7df2ad87"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
