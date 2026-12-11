class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6220/magpie-cli-darwin-arm64"
      sha256 "8c5fe2c27c4e53d3f21ebdc9d127d07939c2295aebffa92eef34da88856d90f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6220/magpie-cli-darwin-amd64"
      sha256 "5bd38797e2096d0dcb01e1226461281ab7a56d56a4a964f0c082407d5aa9196b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6220/magpie-cli-linux-arm64"
      sha256 "d4f0a91e0f1ce61d12c2b5c12dd78035454d99a24771aacb8b19eaacedf29f4d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6220/magpie-cli-linux-amd64"
      sha256 "1f21e2ad5b19140fe46fcc97073d4ad0ec4997b0fc602b5a3945de7f294c44ba"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
