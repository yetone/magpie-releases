class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7285/magpie-cli-darwin-arm64"
      sha256 "ed93ce032e4c86551424037f78627e74d9e5bce82a128b09940894a0969887e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7285/magpie-cli-darwin-amd64"
      sha256 "60183123f6dff969196a29b335738ef9b86ed19d41a786cfc99608e8116daa44"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7285/magpie-cli-linux-arm64"
      sha256 "db5c139265586bec4b45c1bc51aca6486843005cbf88dd4ef76d090884b031a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7285/magpie-cli-linux-amd64"
      sha256 "0740d62f34d45b69395b448c2d10c6b1bf773db4364409230ba83420478ba9e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
