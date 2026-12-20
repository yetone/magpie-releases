class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6856/magpie-cli-darwin-arm64"
      sha256 "85334d45af6a1e30f7c36b24d81f7cc2d88d2b77d991e29b64c6edecda63b04d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6856/magpie-cli-darwin-amd64"
      sha256 "c7bfc3f63606c4222b4d71c3edd23d6b689034ee0d3d5f19c83f568b3c42f270"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6856/magpie-cli-linux-arm64"
      sha256 "2b3e21dbed15118342bdecb85964ccc8764e89b026cfb43c5373a56199195105"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6856/magpie-cli-linux-amd64"
      sha256 "629c75dff4bb73242e2363336be95e66bea14b6591b77233d9fa822e02c6aafb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
