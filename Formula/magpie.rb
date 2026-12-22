class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7092/magpie-cli-darwin-arm64"
      sha256 "4e5b8e75a62f2c120d8d7bf251ee22651e037f1d17c883ca54b7672eafe370ae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7092/magpie-cli-darwin-amd64"
      sha256 "055c144e9f7f1f55191ef7b8cf9758e9cd5b817458f12cf82deae02d91507bd7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7092/magpie-cli-linux-arm64"
      sha256 "657c511f61ac74fa736fbde9565d451e7293d74c22c50b4f368009adbeefa7bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7092/magpie-cli-linux-amd64"
      sha256 "f64d495a7e997fe33791d8fd1b7ff1d84e67d9d4e8938d1ee0e7ca6bd0e55e64"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
