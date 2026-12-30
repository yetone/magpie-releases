class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8052/magpie-cli-darwin-arm64"
      sha256 "6a95743202c85932c595f23f9a5180ecf00f523aa7c298733e995642a4e72919"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8052/magpie-cli-darwin-amd64"
      sha256 "0d9535f764e1d7de3ab457784079813cf569f08741b75ff5f86edb258eef2410"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8052/magpie-cli-linux-arm64"
      sha256 "120f0dd6720736adc364818ab15a0ca55bdc5f20d5128722e0b355ee16426e7e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8052/magpie-cli-linux-amd64"
      sha256 "2e3e1a9e55b09882f3cdd1f22a45efa3d451b1449046cc63a65d8cc25c1631ae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
