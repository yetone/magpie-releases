class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7859/magpie-cli-darwin-arm64"
      sha256 "26e60f4018e1bea055c749b554a2fd408565f85c16b3a71b1871df13d673c8a3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7859/magpie-cli-darwin-amd64"
      sha256 "04a0c989625ffae3818e8d46022bff545afa94157a152dfe3178b794f22b878b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7859/magpie-cli-linux-arm64"
      sha256 "21dd0c3f2d74dcad603c0d05e20151f172917534a7c76a21ef940aec7bae628a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7859/magpie-cli-linux-amd64"
      sha256 "35a3ab5feb6b3c082169a6d0bc5f3915d6c715dccf31ff323fc8b3f65b541cbe"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
