class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7043/magpie-cli-darwin-arm64"
      sha256 "fd28d6abf2cfeb9aee545e9fdfb173a4f7df1afc70d42a92aee14457358b66c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7043/magpie-cli-darwin-amd64"
      sha256 "d067a70750011097444eb5580049e6f1ea7b43384e653d1f8d85e4eb186c10a4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7043/magpie-cli-linux-arm64"
      sha256 "69f5bf593512451a25af93f24e30145b588b48283b35eac6ac69bad1e66b3219"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7043/magpie-cli-linux-amd64"
      sha256 "8fca7f5e37da79e22e60ff2364753c2ab985bc3d4255a4e70e9d26770410d10e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
