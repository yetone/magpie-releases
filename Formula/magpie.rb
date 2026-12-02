class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5413/magpie-cli-darwin-arm64"
      sha256 "0bd2a26dadb093532e0542b32f9529ae28c380507be3c73b93931999196f1b79"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5413/magpie-cli-darwin-amd64"
      sha256 "22d575762c682d4d1379fbeefb160ca8f92c8014d34c4677d2e6f60633699c7e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5413/magpie-cli-linux-arm64"
      sha256 "235f307a30b3dcdc8a13071e467182d0b6bda5ec4a5de3b5e8c538821eaea058"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5413/magpie-cli-linux-amd64"
      sha256 "279a2dd28da778ed1b3fee3e176eb7af0a9e1853e93829c4989508bba11b0bfb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
