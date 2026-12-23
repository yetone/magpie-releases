class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7284/magpie-cli-darwin-arm64"
      sha256 "ded5f3bf35eb11085d819a6a757779dccf934133b90061253cc89a176fe6fed5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7284/magpie-cli-darwin-amd64"
      sha256 "77afbe2cb90a121bf2285320402ff7a91a0c71f68ab651cc3e15e0c339e6866c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7284/magpie-cli-linux-arm64"
      sha256 "c9835fd54b50b2d71d5d6c83609f13b9200841173744420dcf895bcbbb132bcc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7284/magpie-cli-linux-amd64"
      sha256 "7524e81532062a8c1cdf912a1e65d007816797170868868ba2a3ca58f4fa9461"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
