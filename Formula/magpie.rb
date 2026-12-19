class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6744/magpie-cli-darwin-arm64"
      sha256 "e576a7fa551f6db9f56a3c870dcdeb1e683482974c1662f4ee055ff29c667304"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6744/magpie-cli-darwin-amd64"
      sha256 "26f566c9ac32f478085ae7b99579a9b35eaa896a96f089b34399c03d9874ddc3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6744/magpie-cli-linux-arm64"
      sha256 "cd38efcee1dcb46fc24af3dc0250adeace49ed7ac17ae3b01d7f2bfea2bc5bfb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6744/magpie-cli-linux-amd64"
      sha256 "cc0ea0036c7526dbb91021b3d367951f235eaf30f157da57b5a0d6dd3de51e98"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
