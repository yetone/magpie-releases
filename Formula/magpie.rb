class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5920/magpie-cli-darwin-arm64"
      sha256 "bb422543b61305d853e1f6764fae8e740096492a74b86ad50708d07f1c0ee391"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5920/magpie-cli-darwin-amd64"
      sha256 "fc3bdc42cc8a5e965e08ff24b029fc4cf73c61a4c2a5dc54df9fb06336c67bdc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5920/magpie-cli-linux-arm64"
      sha256 "04002dbc0a8d1db25a10f8b8283ee4e849ec22de204d9f0d0241019c8fc1142a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5920/magpie-cli-linux-amd64"
      sha256 "70683d7b538cf346ecb90f98ed0f47531ed582ecc90e58de01492395b3d2f55f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
