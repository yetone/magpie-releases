class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7829/magpie-cli-darwin-arm64"
      sha256 "6679d4b864f01d251aa0a6f676b6d352427e09e7b313360035284903777cd050"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7829/magpie-cli-darwin-amd64"
      sha256 "4799d27c37a1bbb38a103e9946abae0591011141b9873e9894568e7c3f68652c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7829/magpie-cli-linux-arm64"
      sha256 "8a3cb0f22c2270e240a91f40cb2d20e99ecbdfef56771c600edce51b5039ff05"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7829/magpie-cli-linux-amd64"
      sha256 "a911d1b2c68fd301ca731e90da700235a3765b70b1b47745e826bd835c8decb6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
