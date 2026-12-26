class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7754/magpie-cli-darwin-arm64"
      sha256 "fcd33eee831fe064ef445e24f5710ce4479ef2dd6c5b92262b3a99c585c194d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7754/magpie-cli-darwin-amd64"
      sha256 "c5470e6ca89d2d2b202443a4428df70b553c62ea13b30099ef2468187d75d791"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7754/magpie-cli-linux-arm64"
      sha256 "3ced9bcb981bc102b22cf3bc48b100cd10b81b2b96964288ce3220054865a756"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7754/magpie-cli-linux-amd64"
      sha256 "1a4c03d42eeaa2d4c187b7af1bbc2355f75fa6f11b6a6ea8ffe672c802dab598"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
