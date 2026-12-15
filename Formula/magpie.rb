class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6597/magpie-cli-darwin-arm64"
      sha256 "cc7eea6d84393d872a9c2f490fb3ef37e7b5a28cac90dffb451a3ca1e7736e83"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6597/magpie-cli-darwin-amd64"
      sha256 "1c0f1451d966715711f2f62a85510135c53a7e8b7def28cacfc5bf6cee17929f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6597/magpie-cli-linux-arm64"
      sha256 "247f6517779a67b851137e2acd7cfa75d8d48af77f512fdec23f797290fd88d7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6597/magpie-cli-linux-amd64"
      sha256 "badd57483acc15da5ec1168e89bccfd03b40bef2b8970f2a3a784540ad431e93"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
