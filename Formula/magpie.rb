class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5827/magpie-cli-darwin-arm64"
      sha256 "6e3cbdf50007d6dac62e2047dfe935aa1928b49db48aeb22a564c37642c8255c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5827/magpie-cli-darwin-amd64"
      sha256 "5c307b39ea1942bc0feeab51b2434269606e5115b750b30edcb8cdb06de045b3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5827/magpie-cli-linux-arm64"
      sha256 "3615add1f2b9259ec487b459a59b725fa77104c9afeaf0fc1f2c0d34d7b1eff8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5827/magpie-cli-linux-amd64"
      sha256 "c80f71a6faaa0de5a449b0c31f71fd0e5c7e0a5c40035fd8020487e0b23e95aa"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
