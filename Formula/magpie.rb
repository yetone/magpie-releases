class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6300/magpie-cli-darwin-arm64"
      sha256 "6f291dd1e3cae63b842fec8b8164e8068eeae5eda52d93fcd77208599678091d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6300/magpie-cli-darwin-amd64"
      sha256 "713627b8df431af5c9b58c34fd234b6793afeba6b7751484a6de6edc71a1a922"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6300/magpie-cli-linux-arm64"
      sha256 "e6220be15def2dca007ad06cab9249b934d7343d4075ce007283d51625898312"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6300/magpie-cli-linux-amd64"
      sha256 "406bbb965c498762f61e8eaf207b80c1f6259a39538bf7f7b4dcc3fb0ea7ddd7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
