class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6806/magpie-cli-darwin-arm64"
      sha256 "6bf72229040e014e203b483c1f0b5fdf0b3299ec59f204f96a06a93f38c8e5f1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6806/magpie-cli-darwin-amd64"
      sha256 "7e7b0454d74ade4ff7f73794bde088d4ef68edb1a8df3b65a1ac10162d905889"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6806/magpie-cli-linux-arm64"
      sha256 "0b9ddbbf22cf7e5535e06475f8ee70e613ba871866cdb837783c2d6330ff6d20"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6806/magpie-cli-linux-amd64"
      sha256 "8bb0fc6360b69b06cdbfb77903ffaf60145a7e295a384ccf371a6bccd4e949b9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
