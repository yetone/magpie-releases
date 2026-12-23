class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7192/magpie-cli-darwin-arm64"
      sha256 "5694b307a2340bd59f3917dfbc1f70781921b3ce7061db507fb47ae3bf506650"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7192/magpie-cli-darwin-amd64"
      sha256 "d8d71dda28714f8cca88bd6b96925306c6d778b513088b81feddb24e76e62941"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7192/magpie-cli-linux-arm64"
      sha256 "2bb05b828d0192ea1ae1bcf8bc4e991bf2affd8aeac81e4aa80f030c02c97564"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7192/magpie-cli-linux-amd64"
      sha256 "0a9edb9c9a018599778f18dc45a0703f6eca779d34563f9b44ace59e7fa6de31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
