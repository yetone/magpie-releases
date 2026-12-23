class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7258/magpie-cli-darwin-arm64"
      sha256 "f6783c89be0afef75058500e385d8f25854d01c86ee24afe708040c73b36213a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7258/magpie-cli-darwin-amd64"
      sha256 "598b93dbd0f6cbfd2c3070d01a6cece3ac92749d6b2d84baef0bb14c0b20d958"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7258/magpie-cli-linux-arm64"
      sha256 "32cb231e4fb4458f37c239c4f2d620adf2cbb237d2a8bdca3864baddde4be62c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7258/magpie-cli-linux-amd64"
      sha256 "36e371c84328ee67733160f46ee90ae3ea9b390c7388b13df1b2b82ed2d1cb6b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
