class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6173/magpie-cli-darwin-arm64"
      sha256 "1e0f8941d0f727b91276c8d41a79a3c6658bcff862c4b976a0feb6d58e4a41c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6173/magpie-cli-darwin-amd64"
      sha256 "66fcd17a1a2c0bf43ec71b2f6d55dbb65f8a4140134909461f52f7faae105127"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6173/magpie-cli-linux-arm64"
      sha256 "d84df82c207d6976e38f7765f606e7a0c02694324332975d4f05a6d161c91d19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6173/magpie-cli-linux-amd64"
      sha256 "44e30f3d889f3d77295db76ae0590aced88cac77d4e0e45dcf021b74a53e6415"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
