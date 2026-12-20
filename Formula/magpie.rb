class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6945/magpie-cli-darwin-arm64"
      sha256 "258a25bbc493b3cac772b82f1c0455c569e80418563389227ca9bb13f59674fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6945/magpie-cli-darwin-amd64"
      sha256 "b922c6b18c79bcfaaffd98f4bdf24310cf71cca0a0f6fe02c3dd193dc0e0edb7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6945/magpie-cli-linux-arm64"
      sha256 "0406a4a790c44aad34a4be9813aa964f59421642c46ae4120c966f545f3ad775"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6945/magpie-cli-linux-amd64"
      sha256 "c00aabad08f7ec6fb2d41dc1c15aaa4127291463e02b00544e042aa4f9be0fa2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
