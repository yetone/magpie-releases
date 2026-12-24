class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7471/magpie-cli-darwin-arm64"
      sha256 "94d0aa423a5e6700b740cdb93fc51f408c4f52c885bbd44a3d9a908f4134effe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7471/magpie-cli-darwin-amd64"
      sha256 "6eafed157ffba122793dec20838ee38602fbe4ffc6ffa536469845bee2cf97fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7471/magpie-cli-linux-arm64"
      sha256 "a4a09fb58b894502a9d32b1df3fc23b18e864e6c6666ac2aed0b8222ab8bd9e1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7471/magpie-cli-linux-amd64"
      sha256 "e0d42bbdff401d7ed474c307a291c7b9459eb68b4d97e0edd380ac080122b0fd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
