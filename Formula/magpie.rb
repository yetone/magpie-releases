class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6232/magpie-cli-darwin-arm64"
      sha256 "17b604331599df303aebf464947222fe6f62a4719b08cd0b4fd785d1c3ce471c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6232/magpie-cli-darwin-amd64"
      sha256 "b700c403b2e1a8f101e37981c6994d6bc20b1fac198a0e0269cf8e47174ea555"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6232/magpie-cli-linux-arm64"
      sha256 "50250f95fb3112eb6e4d7389f15a4346280fe1173528c90a3c173a806f727ffc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6232/magpie-cli-linux-amd64"
      sha256 "0a879ec9f1335225e33a665447f4aa43e8a2108978049470d7af1bd9f8a6079d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
