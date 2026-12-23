class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7281/magpie-cli-darwin-arm64"
      sha256 "b07e41a2714a36d9d1430eabc2552efc283ba3eb0a5e5e92d5dad0b8f43f2e4a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7281/magpie-cli-darwin-amd64"
      sha256 "64fb2679ecfe8ad42fef43a2e5073a25a31240f76e85f4e27938e823efc15d68"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7281/magpie-cli-linux-arm64"
      sha256 "9ec5aa3d43becee525d106a8c56c162e5f143ceb07905ff59503183cbb642931"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7281/magpie-cli-linux-amd64"
      sha256 "98a7d2c1c938591cb4b95985c0ea88bad5b8a90b291b46d65710489d26a8f49c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
