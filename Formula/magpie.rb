class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6952/magpie-cli-darwin-arm64"
      sha256 "56b3a161f672781e3f5cebd0eea99b3ab4c9ce55d2302eb8fa551c53d9ad92b1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6952/magpie-cli-darwin-amd64"
      sha256 "8df35c7cddf6775f89632bf61404f699d0dde0f7e1a6ef7a7e7f904dbd4886d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6952/magpie-cli-linux-arm64"
      sha256 "fce5a77d9c1a9fe7ad79e3fc73cd10336ea10c190a7784a245fe8836f0d8509d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6952/magpie-cli-linux-amd64"
      sha256 "a008b2d33bd5e4b0b2144ef3fc853ec82b5bf1cdc35612292b2846a0bb041522"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
