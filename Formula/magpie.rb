class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7783/magpie-cli-darwin-arm64"
      sha256 "a007a0553df6ae32da85185274bfab4c59f1f6be263f5275bfa07a66ea9461ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7783/magpie-cli-darwin-amd64"
      sha256 "68a630e7d228d0793c18c10ccfbbf019ef5fdecdae871eb0ca39b642144ed095"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7783/magpie-cli-linux-arm64"
      sha256 "ec73e2c22819c349c72a8222bd92b4c6a77e2ebb76262e62008ede079bed7362"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7783/magpie-cli-linux-amd64"
      sha256 "0a58a76dfbc3fd8a01a0288bf903f48a36097c696782e6b91e634a7ef8fbb970"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
