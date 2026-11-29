class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5067/magpie-cli-darwin-arm64"
      sha256 "ce43c6035144708f70ca592fdb906ce5c69fa1a7d64e1b2350e5517e934755a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5067/magpie-cli-darwin-amd64"
      sha256 "6a14d3af0fc2201a85e4ebfa34752b00fab41a41f2b818b3a74654290bc3f347"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5067/magpie-cli-linux-arm64"
      sha256 "4a563f1be20fae921aee7a3d018661d9fd06addf7adf9eddd0cb22fb184e67df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5067/magpie-cli-linux-amd64"
      sha256 "0d207326109790eaea19ea507073c5c8a98de3557e4bb03043fd6a88ed5b7e6d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
