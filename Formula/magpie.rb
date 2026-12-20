class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6979/magpie-cli-darwin-arm64"
      sha256 "5262b27a318dbfc5f66c74ce7adb7737ab935596e65ad701583c573ef7ef386a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6979/magpie-cli-darwin-amd64"
      sha256 "fd4e8b8eac44dc8f813c1a99c784244e2bcbf57aabfbf099f2369aa8578e9e3e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6979/magpie-cli-linux-arm64"
      sha256 "5ec55f51efcd76081797dc0fd9770ae6e9a3157bfbf3917d3a21d5b376c93179"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6979/magpie-cli-linux-amd64"
      sha256 "2db5f39d9050710c3faa8caae45b3ec0eea1d1c0b9bcde11c98179093b6b1fc5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
