class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6657/magpie-cli-darwin-arm64"
      sha256 "5d916f4aba07529e37df0118f9a8edcdcca72ebfe8fa3d8de0652149b3e7e33b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6657/magpie-cli-darwin-amd64"
      sha256 "29c9438f344a94d2db0fa49f98432221131848bbbbef9d75cdf196ff39cc61ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6657/magpie-cli-linux-arm64"
      sha256 "3f2d3aa095d73ecc5e62b204663a7c433642819fc3e73a7f8f1e8f64f17fa0f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6657/magpie-cli-linux-amd64"
      sha256 "9bf35105ad4f370c35b48d2143666e9cb2822586915519c0989a2c0e99ca88ed"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
