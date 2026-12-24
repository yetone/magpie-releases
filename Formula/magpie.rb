class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7437/magpie-cli-darwin-arm64"
      sha256 "08024ee1d3e1c3e6119aedc5e37a9495b35c18ccdd23bd0f9407986333eb9398"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7437/magpie-cli-darwin-amd64"
      sha256 "a413215176864dcd1c86deb4d0645212145621d79b73c1b3d53e5f6366e4566c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7437/magpie-cli-linux-arm64"
      sha256 "4283d7838296f89114e47f86efc936d2b243b43478b35d9b69ccf6db60f910ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7437/magpie-cli-linux-amd64"
      sha256 "16c9669aef0d62046403b2b66d85d0269a04330f77bebef9b92cb87a49ad5b60"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
