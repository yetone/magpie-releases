class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6421/magpie-cli-darwin-arm64"
      sha256 "e026d8f33bfc5bf87e67248b9eabde9b2440f24c6732307e2f3c71229c1fc73b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6421/magpie-cli-darwin-amd64"
      sha256 "6827912bf0b800a3dbb41c5eed9bf2690b81104f7d31593af9736f6448b63268"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6421/magpie-cli-linux-arm64"
      sha256 "fd3b3e2e9141732a55457dfbbd4d8965ce636b1e04227dae0e94d179282590f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6421/magpie-cli-linux-amd64"
      sha256 "b21241b7f7ec9b313a7d16d0dd88ce8bd275de732adcfb87b312c3617b47c35a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
