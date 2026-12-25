class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7548/magpie-cli-darwin-arm64"
      sha256 "c6929da82969b8bb6994eedfdf1a61ee1d59ffc301fbd9fcf6cba6a5445f563e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7548/magpie-cli-darwin-amd64"
      sha256 "4c823c7c8ee88d210fd4d3b30b55e8658f8a79d9140074f78e0d2a8d07dde469"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7548/magpie-cli-linux-arm64"
      sha256 "40f3dd3a74f0af4db1e76622e6e7f843a689ab7ec38a5c88f7444a4f0e54f95c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7548/magpie-cli-linux-amd64"
      sha256 "2628efe43a40651c08429ecd63e665c80061191a8f731be534d1d8026e998eb3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
