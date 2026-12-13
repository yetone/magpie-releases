class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6404/magpie-cli-darwin-arm64"
      sha256 "07ba11fab29474cef122d58b6a97038b24dc1ed27276c6d97d0400f3264ede0a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6404/magpie-cli-darwin-amd64"
      sha256 "09b542b62732a577adb31cb97ef3b2f26852ba51320334768aabf78f2c6eeed4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6404/magpie-cli-linux-arm64"
      sha256 "e9f66800dc508cb1b6e27ea2eae8838b9647ecd9e3443f3549e766f564056ec5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6404/magpie-cli-linux-amd64"
      sha256 "0ba8e31d571a4129d361a9faef2bf17b524c187c9f3bb27cdd2e25b2864feb36"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
