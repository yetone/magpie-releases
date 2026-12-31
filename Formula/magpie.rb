class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8169/magpie-cli-darwin-arm64"
      sha256 "b85918eebd90f5b63a87e3d8548ebefb0b9caf869e557098d0ffc1db19dc41fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8169/magpie-cli-darwin-amd64"
      sha256 "e487646615ea50d8b98552b500ed94aa88e70a501fab734671df2b8023ff49c8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8169/magpie-cli-linux-arm64"
      sha256 "8d0ce079d3969096f69fce66cca01883dce0516354738c04846fd6216295f48f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8169/magpie-cli-linux-amd64"
      sha256 "8848677ba9eacabd5b83aa90be12cd8cebecc6c651c854db17972f5e15b67567"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
