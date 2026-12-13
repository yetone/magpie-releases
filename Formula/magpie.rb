class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6364/magpie-cli-darwin-arm64"
      sha256 "e5d7bb44308b7247b488c0bd1a97f946af298454485c96f4f847158f43895671"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6364/magpie-cli-darwin-amd64"
      sha256 "2803168f7c7b373a24d9db658414840dc0888acb21b9387f033b46cf1de5dfca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6364/magpie-cli-linux-arm64"
      sha256 "daabd5e3c48f02fae54bbf64dd3210c5dfc1228c9468c6b09d2e7fca20b584b4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6364/magpie-cli-linux-amd64"
      sha256 "3c8dfad15b2a1b6ced03ddf8c02cee2724e122be37f9030fb597f8aea84c1920"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
