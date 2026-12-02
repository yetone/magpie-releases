class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5438/magpie-cli-darwin-arm64"
      sha256 "9081f0851448f8d476ff5309f55e0e65f38589978b4d55a4efcab9487c3dc988"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5438/magpie-cli-darwin-amd64"
      sha256 "7dadb0eb7b88501be23c61522744292dca1cac01d4c9c5b4ac222a5cf4f3715d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5438/magpie-cli-linux-arm64"
      sha256 "2bd30a8a5031d125469ca7ed8da30116b932d0c1bdb9adaaeb3c06932b41f1fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5438/magpie-cli-linux-amd64"
      sha256 "22bb4837b91bce4861952a039f126e5e162077e724f2350b039221a595745e3a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
