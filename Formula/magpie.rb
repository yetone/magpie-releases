class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6501/magpie-cli-darwin-arm64"
      sha256 "9f7411ea5ae7cc996afbb0d5fadea50b8e3233b68fed836254818de88c486247"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6501/magpie-cli-darwin-amd64"
      sha256 "77e56bbabee31c4d6261e98a4253a317d674c98343ac47e2a55accc050c6a54a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6501/magpie-cli-linux-arm64"
      sha256 "d9a203a5f02b664142a0e33e3fdb6c7a73a1d3ad144c6c137780a28080eacc98"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6501/magpie-cli-linux-amd64"
      sha256 "0854c9e2f6a189a14a7d2466d2a15475a5555f49ff1f1d68dbd9c3c5c85e2c2e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
