class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7163/magpie-cli-darwin-arm64"
      sha256 "a034cb53e0f54a1df2e3582f91e4b8ed5899cfb4f972baa0037e5e72ac9919d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7163/magpie-cli-darwin-amd64"
      sha256 "f386c8f0b9c0679c87c641c9850319902af3cfe33a078166d3460def980272c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7163/magpie-cli-linux-arm64"
      sha256 "def2d880781eeac61d427bfc7cbf37c85b28c7e0cbde53486fdd827847f93633"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7163/magpie-cli-linux-amd64"
      sha256 "58833c98a55a2f7849eb001e3e1d79cd7334e65602b381a2f20fe6a30e0445c6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
