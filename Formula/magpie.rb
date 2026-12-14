class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6479/magpie-cli-darwin-arm64"
      sha256 "9a30c74501ad77a6c4ff71ed485d01c972211ae1c473827fad2ab3435b46e3cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6479/magpie-cli-darwin-amd64"
      sha256 "147737ea74e298031e2127ebda1d6f6a9b50f4abe01b0be58ad82f5138ddf9ba"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6479/magpie-cli-linux-arm64"
      sha256 "f6ff4ef0486e625c0dbbc96afe1bc13818eac1c085d268353bc018d1901ac32f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6479/magpie-cli-linux-amd64"
      sha256 "24437cb5c5e9b0dca94c7b1b0f52b003dce66f751734e2db8815c5b8256d4894"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
