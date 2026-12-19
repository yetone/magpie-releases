class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6735/magpie-cli-darwin-arm64"
      sha256 "5718aaf4873946a352bc853b40857e255ed32ec20533da2d8bb6cc7526b63a37"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6735/magpie-cli-darwin-amd64"
      sha256 "60f6848ffe59e1b06b038a09bde58d43f315e2458c4b05c41b34abd49922b0b2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6735/magpie-cli-linux-arm64"
      sha256 "2e6c4ae607fac5a4d1b0d0127a3079217d29ce53bae5368ace6045436a5390a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6735/magpie-cli-linux-amd64"
      sha256 "02974c69d28223543f7b6511ee603fef54f9456dca9b2bc7d3f0f2f5fc143b06"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
