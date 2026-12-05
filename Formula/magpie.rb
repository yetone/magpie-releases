class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5735/magpie-cli-darwin-arm64"
      sha256 "39604546528c86bc1500f8cb185058a96705fc4d361fc38984b30daf44741b05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5735/magpie-cli-darwin-amd64"
      sha256 "733257fe331ee0ff11909828aad19a62c9b538bfe509fec34ad3e3e4557c34c0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5735/magpie-cli-linux-arm64"
      sha256 "2c7cfb83213cf7c51361e2840a257163350ffce0cdf562fa62eb90a4de045443"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5735/magpie-cli-linux-amd64"
      sha256 "1b63d5a6fc8888eef844d10291bd0550a5dff203d4502c21bb6d96ffbe2d15b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
