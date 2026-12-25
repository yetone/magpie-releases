class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7552/magpie-cli-darwin-arm64"
      sha256 "cacb18359b73f750f4737befc001944fcf8bb2e3fcd0d6b599f8e90fcefbaefe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7552/magpie-cli-darwin-amd64"
      sha256 "bc8578a02c85b61d6a002d84eddc6189a4f8ba8abbb0b45a5eb0d789f687b007"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7552/magpie-cli-linux-arm64"
      sha256 "eed3544757d1577e9451848f66b7cf8126d37342f84300a71433098e105fb09e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7552/magpie-cli-linux-amd64"
      sha256 "24df89656ee5bb7670d1bb81f83a008fbb61423405298204ce82e32e3ecd097e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
