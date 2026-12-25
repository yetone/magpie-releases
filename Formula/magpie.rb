class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7587/magpie-cli-darwin-arm64"
      sha256 "b46a3460e6b39cbe8aebe553ae40a5015ab70639e577731e1c88536b9dd10577"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7587/magpie-cli-darwin-amd64"
      sha256 "ef80c909ffcfbc5c0d5ec061981476bfe7a10a5b4b35cfbbbb0fcade8c47834c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7587/magpie-cli-linux-arm64"
      sha256 "d871e3258ee093503dbcbee397b687cfad40a4beb8282c69ce6c15adedd5e064"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7587/magpie-cli-linux-amd64"
      sha256 "37c7b133ee2c362a433be1691152154a98c09e9cdc8d5f824760dad98cfceb7b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
