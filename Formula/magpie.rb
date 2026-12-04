class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5579/magpie-cli-darwin-arm64"
      sha256 "d32ef47a31bd0ef95c4ff3e04e99cd4fe8fe1c25661f81e57b3b426b2a2bda96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5579/magpie-cli-darwin-amd64"
      sha256 "2ae2e986f51cc9ba25afd7e50e7d3646b9c12808d34cb2708c48218fc386d981"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5579/magpie-cli-linux-arm64"
      sha256 "519b990dcb25bc3aa232405bb802254a6be56c09bc055c7848704c67c13ee1ff"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5579/magpie-cli-linux-amd64"
      sha256 "09bdca44e9dac99472bc7a4d0c06bb05e2fac71e4e58c3284b19712919584d20"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
