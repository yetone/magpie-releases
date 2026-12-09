class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5997/magpie-cli-darwin-arm64"
      sha256 "60064575e095afe0face3ac9fbbb049d08a28d3e26f8ebfc00142b015f2bed52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5997/magpie-cli-darwin-amd64"
      sha256 "3b39fb5c41b35797ebec4adb945bea7bf247473fa7d8a659aa35a74c81252417"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5997/magpie-cli-linux-arm64"
      sha256 "8ca9da12c9daad47d2a1c055a28eab463c32e38fd4de4557e26c61de574e2e41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5997/magpie-cli-linux-amd64"
      sha256 "c196a7022943fefa8ef66484f5acfe06a059d06198c5c679aab0912d63999dc5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
