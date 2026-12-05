class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5714/magpie-cli-darwin-arm64"
      sha256 "b218dfe20ed8103bdbde5f4836994d6ede7629727ed3d6cb7de0ee608a29fea4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5714/magpie-cli-darwin-amd64"
      sha256 "6b104f09805907e00fdfc66845bf21dfc8504089be5279137484c402da985edb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5714/magpie-cli-linux-arm64"
      sha256 "f919e9e26a7d2e8b59eebc0a55d3c4a887860b0d4d1d6d2680d5e9c7221b9609"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5714/magpie-cli-linux-amd64"
      sha256 "e8920a8bf218bcc9dde0ae942ca8ae0e51efaa6c55e3b8df56cbcfb28b400501"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
