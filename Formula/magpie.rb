class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7153/magpie-cli-darwin-arm64"
      sha256 "b5d92a3f1751138cbd1ba923b737599031ce983cc18b88f8b6e036e3a11bb7d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7153/magpie-cli-darwin-amd64"
      sha256 "42de9f33806a18fe4a1ea021d238e60d9ef033e1847e75ffe5daa8414d0031ab"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7153/magpie-cli-linux-arm64"
      sha256 "dd4cdf567cc2b7e523ccccb6dce4f7b2ad46b25af7eeb6ca77a763aab7391be5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7153/magpie-cli-linux-amd64"
      sha256 "ab6aef878dfdd2a77c12d5d9275bc71f6b2b7aa3f14824d12f6c4243570ebe1a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
