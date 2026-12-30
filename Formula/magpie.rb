class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8074/magpie-cli-darwin-arm64"
      sha256 "946d409f31f0a8f53430b1108469e4479d71ef1242d78a5743fce590ba03c687"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8074/magpie-cli-darwin-amd64"
      sha256 "66bb1cadf541476531ea986891593e673b23f628bf379782984c67bdcba93584"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8074/magpie-cli-linux-arm64"
      sha256 "42bd68d03da7b179f97204faee62c60b36420e5e0f5d86e83624caa6c786eae4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8074/magpie-cli-linux-amd64"
      sha256 "5d2c579e275996734c4d356411985bcbe05d07ac4e33d3aa3e2c2ca454d77524"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
