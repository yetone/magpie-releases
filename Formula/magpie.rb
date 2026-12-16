class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6616/magpie-cli-darwin-arm64"
      sha256 "608b37b29ddce893579f201dd2c5adaacf174df8482df2455b2d3194129ab065"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6616/magpie-cli-darwin-amd64"
      sha256 "ca426b3c3e4a3bffbc32110728158aa27e8db2ec140d7ca92dcf38979b7905a9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6616/magpie-cli-linux-arm64"
      sha256 "812b8ebc575aa6a14629c42ddd9d45bf7cb3a98bb9c389e97fe96b4d776ca836"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6616/magpie-cli-linux-amd64"
      sha256 "bb75203386de6c7a6611619f06a9b9d70fdea6d7dd20aeb9567581bfe56049eb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
