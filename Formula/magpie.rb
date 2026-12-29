class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8035/magpie-cli-darwin-arm64"
      sha256 "11d574cce9643e63e8e3b101005f6626f13f40e2046f73615a04b4ce9eafc35f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8035/magpie-cli-darwin-amd64"
      sha256 "b8ee6bfde51a9be3fd0335f2e4131c53ba23dfc8cbbfc1f5e4937ddfa74420d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8035/magpie-cli-linux-arm64"
      sha256 "c4a9a54074354feb0e9f768d5de408da0a79a9b05d542c8d884f73ef729e2631"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8035/magpie-cli-linux-amd64"
      sha256 "1aaa7d197aa7ec7d94127778b5b5251d94204ea28c4a3bef1d5e6aee4f5640a1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
