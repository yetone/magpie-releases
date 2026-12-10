class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6142/magpie-cli-darwin-arm64"
      sha256 "6867e646bba01936a8d6588dfd708fd8cdb03049ea83c1ecb387540c28ae3b4f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6142/magpie-cli-darwin-amd64"
      sha256 "1a22a4aa8d401c165405fff905f620034383864b29dfcff0ae35c42e0fafb543"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6142/magpie-cli-linux-arm64"
      sha256 "16e91fb618293a7b7ab5182b7f3422e1c8a06d1ed18502dac6586422a673bc05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6142/magpie-cli-linux-amd64"
      sha256 "9c709384dd5a2729cc654d6b20620c00f6dc71d435f29cb94607553ec0f6c777"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
