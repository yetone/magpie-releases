class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5179/magpie-cli-darwin-arm64"
      sha256 "4cd561b83fbe1fe45e7a55b6f78f91db0044f6bc59d0f42612ae9bc0ebdcef8e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5179/magpie-cli-darwin-amd64"
      sha256 "7f1786315c5227bd561c2624f5426f27ee012a8c4646c6e605f3b65cb3a6356d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5179/magpie-cli-linux-arm64"
      sha256 "79edcf39ac93df4f35044de1d16f23379fa8c251079f0ee956e898bb0195814e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5179/magpie-cli-linux-amd64"
      sha256 "64652be1aaddee2730c1a5901dc036825cd3a11f6d82ee6e6581f3a53122dabe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
