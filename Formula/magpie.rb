class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8259/magpie-cli-darwin-arm64"
      sha256 "c8916ca8cc5db73ff4c7f8dde1d8620230c92d61c735a9aa87e4c94a18c1f36c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8259/magpie-cli-darwin-amd64"
      sha256 "4510b38359f12b2d5dc2c229ccce932067c986f8bb9ae32d253489c7b9e48968"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8259/magpie-cli-linux-arm64"
      sha256 "7d4af67bee745a48d288fbaf4e80b1652cce5665fc646b667adf629d740e138b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8259/magpie-cli-linux-amd64"
      sha256 "6fe77fe11628f5f3f3e33a97a5332ea5134378fc143b2a3aa15adac680d31856"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
