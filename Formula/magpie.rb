class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7327/magpie-cli-darwin-arm64"
      sha256 "c8ee27918c4c72b7e73f1df516f9c4aa1661859da7e53a1477cd175850a07a88"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7327/magpie-cli-darwin-amd64"
      sha256 "04cb6174860c196ad520c29c4179ece578824707f0b8fcb0a00c9125ade1a34b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7327/magpie-cli-linux-arm64"
      sha256 "d78e3dabadb4ae5780f5e07bd1adf20554860c2d959ba1b2acc3d03c34b7f189"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7327/magpie-cli-linux-amd64"
      sha256 "9e920de15b76299cc642bef8202e4729ed11741e0cb08c262ca5749111215a92"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
