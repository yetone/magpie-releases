class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7370/magpie-cli-darwin-arm64"
      sha256 "bc651651b2d5ab70fdf1c90f84c9d58d1020e52f2eb68799c5dc1e2f99016933"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7370/magpie-cli-darwin-amd64"
      sha256 "ae5d78227f5a67c8457793a76e134b54ec5a030049984828035437dea8150cbd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7370/magpie-cli-linux-arm64"
      sha256 "877211f82a0ae09b4f89bdbb49c938d342f8d6c3a3f734b8e0422d8cce97befc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7370/magpie-cli-linux-amd64"
      sha256 "0ea5d56b711710321b26c8d9ca519b2e1f8e2e255cbed56631155a0cd94421a6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
