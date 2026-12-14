class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6483/magpie-cli-darwin-arm64"
      sha256 "0a72f8b3ca26f11d25913dd1a2b64f7d80ca69819c2ca4d7d118dc57a4fcb570"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6483/magpie-cli-darwin-amd64"
      sha256 "ecda421510934433f233fe0994ff2e7514815937f46b39b4dd97546682fa1979"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6483/magpie-cli-linux-arm64"
      sha256 "d27b6eb41bea31e128eca8579e508573c9ab0fc084d6df31b6f5cf835a9245be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6483/magpie-cli-linux-amd64"
      sha256 "701b8b31f89127e944710b7d3f06bc5fa809b2f8a48ee2055db0429d6aacd57a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
