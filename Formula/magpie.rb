class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6793/magpie-cli-darwin-arm64"
      sha256 "c75138a7f92d86c10d04237cc704684f6e642ff885288a4f9d8e340dbe9bf111"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6793/magpie-cli-darwin-amd64"
      sha256 "4c2b5069f1b2f3665ecbe20d08b0433a944c01eb24268ebffc250964c0b61a05"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6793/magpie-cli-linux-arm64"
      sha256 "8e76994d03f844a2e66e17720006826b3a4e1439f74eede8c2647dc88cf536ec"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6793/magpie-cli-linux-amd64"
      sha256 "8f19060dc6ef8c036077e97d6ab901da5582c55d8dec6dd62590bb9366300b96"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
