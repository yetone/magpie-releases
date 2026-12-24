class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7469/magpie-cli-darwin-arm64"
      sha256 "ee030fd26fdb2363e671e589eda4a103aec1abe9faf87bf5d4706958bdbd9efb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7469/magpie-cli-darwin-amd64"
      sha256 "1820b4f86012f5c14487a94262dace6e0629eb8ecf09b747f02f8aeabb0a4772"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7469/magpie-cli-linux-arm64"
      sha256 "ec036f9471cbd7b18da0e2c85d5e61591f83e22e3f2328398db38a69038ac1c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7469/magpie-cli-linux-amd64"
      sha256 "04bf01370e60120516d5500b7076b557da0f25baf8d8f8a9650654e872ee6f02"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
