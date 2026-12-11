class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6175/magpie-cli-darwin-arm64"
      sha256 "3dfb8704585c017fb6e85b330a21758eebfa4af84b43ead620713e01db6a7f35"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6175/magpie-cli-darwin-amd64"
      sha256 "6013b33aaa441b1069b6bbee6b01b6a7d3378440fd40c80a0ac02c87196488c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6175/magpie-cli-linux-arm64"
      sha256 "44f9f226032b5aa20e339d8083200b0367be2a4638562acf4753714d3e7ebea0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6175/magpie-cli-linux-amd64"
      sha256 "fa7073b32e9dedfd97582faf56e57de82b1accc57a6e0fb113c0cc466189d2f1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
