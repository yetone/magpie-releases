class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7496/magpie-cli-darwin-arm64"
      sha256 "7a9129b5b28f23368dbeaeb7e9571dfff8399672f6e5d33fdac57206ddee1099"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7496/magpie-cli-darwin-amd64"
      sha256 "2594415d2fc16b529c2fe571855b5928a218c6e094889b5c8462eb51402ad12b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7496/magpie-cli-linux-arm64"
      sha256 "e14dc0974a62db05308d084bbbe751b8bc8262a614d2392d2a081528d9e6b7f0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7496/magpie-cli-linux-amd64"
      sha256 "085e34a58ff84306eda76b6ace5df34422b0fc259a80a9eb018342723521e5bd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
