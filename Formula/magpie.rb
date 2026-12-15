class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6567/magpie-cli-darwin-arm64"
      sha256 "9f7db3ed2bb9f8cfb8642580079f2e0da6a6c771d4cd28649bef4280c907a0b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6567/magpie-cli-darwin-amd64"
      sha256 "860adc639968ad77b9953366312649fe86d33145d0aa51d68fde87938fbb28f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6567/magpie-cli-linux-arm64"
      sha256 "0571e75a5cfa3e240954b6c54f1dbe9ae1d51f3ff1203e0fd5a7e643e67ddff9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6567/magpie-cli-linux-amd64"
      sha256 "2d9960fc5df11a4a4fc7161d9c8d871ae0a22a4067ec55a301c547e0bab97571"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
