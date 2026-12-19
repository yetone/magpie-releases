class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6802/magpie-cli-darwin-arm64"
      sha256 "c303a6f0be8f49b339087b73a4ed5f77e8fbeeb728da701447f9d561adf29dd7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6802/magpie-cli-darwin-amd64"
      sha256 "7fa01cb7ef6d8985411c6fb37be1a881e3514e0973e8989276c87c969785f04d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6802/magpie-cli-linux-arm64"
      sha256 "09b29e11597c155a052ec47c1c96ae91a0b3fccdefc9bba84269072378a40f61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6802/magpie-cli-linux-amd64"
      sha256 "79f92585402bd8d6dad7724bf2a2e77ec12cecab768062f1d4ff77570dcc92e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
