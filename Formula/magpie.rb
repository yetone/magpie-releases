class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8077/magpie-cli-darwin-arm64"
      sha256 "e95d2766cd02760259da5079f54ec733273935523bc96767764f4ec5a65942a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8077/magpie-cli-darwin-amd64"
      sha256 "7932c16710d57215beef4df029a5d561e2ba639a18a224f7480ebe8f9b0939e7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8077/magpie-cli-linux-arm64"
      sha256 "e321b5282f96e38a9c01621c3b60f9da220f99821a0d800ea0d306023849e682"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8077/magpie-cli-linux-amd64"
      sha256 "0f7f0accc26039b9f4a7fead13c395df8708713ecb88d7b3fb6414e31a59db6f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
