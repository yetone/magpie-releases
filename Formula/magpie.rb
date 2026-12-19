class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6825/magpie-cli-darwin-arm64"
      sha256 "24a5e3cb103f21135cb18f0ecb2e0a0e3ae9f7605303f564fddf2d827bfadecd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6825/magpie-cli-darwin-amd64"
      sha256 "1895d095877e2ae8fcf8c7a151b07c6e05f02c4d7f261551effebc0f0e40d7d2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6825/magpie-cli-linux-arm64"
      sha256 "f43dd12a837978298296b4194901b83a3e37809d8c72b4e54f5d45bf874b554b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6825/magpie-cli-linux-amd64"
      sha256 "8b862d866c43f63945ebff76ff2db455746489d19c44d50d79272c05fc61b9a8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
