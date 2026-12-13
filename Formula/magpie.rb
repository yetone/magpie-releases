class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6360/magpie-cli-darwin-arm64"
      sha256 "d84d9d033e89453553467dcfd0ae9440833acb38d32f33716a69e5adbf7d643d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6360/magpie-cli-darwin-amd64"
      sha256 "84fa094a7d96d6f28eaccbeee5d20acc46371e9804e7d8f5e8bf0107cff4c870"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6360/magpie-cli-linux-arm64"
      sha256 "2bcc042e60d7f23545eeabd7f1e0541ae0936316658de519d29d2e75b8d058a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6360/magpie-cli-linux-amd64"
      sha256 "d386e31964921d1f88ee692dc7bee54ba26d584868904cdbfd471d64d5d0f616"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
