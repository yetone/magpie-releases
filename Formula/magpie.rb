class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6568/magpie-cli-darwin-arm64"
      sha256 "a138dd898dab445b741b518df85207eb373b47566fb106a16ffc3dd8673a828d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6568/magpie-cli-darwin-amd64"
      sha256 "09ecb365eccd450c7b240465c07b0a1de787f9c748ec50831d765ec6113d2e47"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6568/magpie-cli-linux-arm64"
      sha256 "c18ffe3084f773b409f0cc9846f3472f09a47f09fe9fcef904b6798a00990624"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6568/magpie-cli-linux-amd64"
      sha256 "253c8fabb6fa5e2cb3281d0af20af0f1a48758cdcca8e574a1fddd560a42eeba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
