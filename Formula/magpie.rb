class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8172/magpie-cli-darwin-arm64"
      sha256 "0111876f14d8ee067bd8c8b11d44bddd3a898e3c253e24faafa5fe9457f584b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8172/magpie-cli-darwin-amd64"
      sha256 "c8bf60d98079802961271457d7e10f031d2b20d545ec20976fb2ccaf901eb933"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8172/magpie-cli-linux-arm64"
      sha256 "b91839d933151771bedc1104cb34e8e763859bb7278babdbb450f7d59c9c49c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8172/magpie-cli-linux-amd64"
      sha256 "ec751264565b98e120f81cd96dd29688b0ba3afdd71c825bf11e3b3f6a2267e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
