class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6100/magpie-cli-darwin-arm64"
      sha256 "7ee60cbf73e9a6b40a8e4c18fcfb83264945073445a1e919c411a0c8005e1167"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6100/magpie-cli-darwin-amd64"
      sha256 "a1139db2bcb9227bb80ede50d0eef3236f386bef29c1154fe1335c6553d17261"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6100/magpie-cli-linux-arm64"
      sha256 "8a31f150642da902f24b80c2ea89df812131901a058015d495b3ec7bdd0c2c16"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6100/magpie-cli-linux-amd64"
      sha256 "f2b1cced609cd980bfbedf0672bca35f2414de694dbce363bddf4dc8139cbe2b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
