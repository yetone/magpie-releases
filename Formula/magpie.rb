class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7974/magpie-cli-darwin-arm64"
      sha256 "c6855441624d0611fa7b063fdb981aab2f4c43f7636a018e3168c9f132226836"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7974/magpie-cli-darwin-amd64"
      sha256 "4bf8f5bbc29c9535a4fb38d47592addd71fc8520502adce1392531df24510237"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7974/magpie-cli-linux-arm64"
      sha256 "01b203c42e4f098c62c54fe7fba37fbd026d082ad0855dc3c5a2e41f4f17b75a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7974/magpie-cli-linux-amd64"
      sha256 "e74254c809d1614d9f3bc72456da15b28005e95fec99b4cabee5d8156a301a87"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
