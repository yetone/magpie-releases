class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5098/magpie-cli-darwin-arm64"
      sha256 "843e7e1e57980788d525f124a586e500029f7180d84b4f3437ea56c892b25792"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5098/magpie-cli-darwin-amd64"
      sha256 "a165df28ea3846c1687cf9e037994261e0aa61aedadb09acc2b5c5bc748002bb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5098/magpie-cli-linux-arm64"
      sha256 "c767700822e46e0cc4eedafba3b8cccb805516931f86dc43d4ca905261a31049"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5098/magpie-cli-linux-amd64"
      sha256 "345b9eecaa9a46b27066401d972051818af3e25f8c8359a73e3a701a5f49611b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
