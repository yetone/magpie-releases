class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6015/magpie-cli-darwin-arm64"
      sha256 "85400d9935b1f6146a412f7ae156371da29d1b990aa71bd822c9c6a2af5cb862"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6015/magpie-cli-darwin-amd64"
      sha256 "9896b399618cc351628c844f9b44c51978643d386dd5a21d92544896e02a5bdf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6015/magpie-cli-linux-arm64"
      sha256 "f18326a6ce993f5848f50ae8f1b371f26a5f4140d7779195fefd03c7c6e07553"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6015/magpie-cli-linux-amd64"
      sha256 "f7b676d445c3488a94fe8b5cfb0df9343becb0dc715372799f230e498ffe8474"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
