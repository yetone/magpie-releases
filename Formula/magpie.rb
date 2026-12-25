class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7547/magpie-cli-darwin-arm64"
      sha256 "142ec941e9fd9523a8b352d744413c7fc13954ca15d7f63182b667997b05673c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7547/magpie-cli-darwin-amd64"
      sha256 "28384bf3e9247f234c0a89d7bb312757e8292948af9eff5e45703e4833d0e6dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7547/magpie-cli-linux-arm64"
      sha256 "ff9ff6f2be43135ccccd2a51911f078431977ba1adb31999deb4e9f87280691b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7547/magpie-cli-linux-amd64"
      sha256 "8f90134fb583a19c1ae86f7c7e79125febcdc8d416dcdcab6948c44a283b7751"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
