class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6098/magpie-cli-darwin-arm64"
      sha256 "9ac787fd37b1820dc57bd142cca67a00903dc0c1a082f68ec58632856e5dea69"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6098/magpie-cli-darwin-amd64"
      sha256 "434ea7f365bfdd65686a7f70a8cc6f96cd0bd78189a38d65e5c27b327ec3020a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6098/magpie-cli-linux-arm64"
      sha256 "631b899f9ea7aa8d46399e144ee4ca6e26b7ded68248d5b99a4e9308f0062d91"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6098/magpie-cli-linux-amd64"
      sha256 "06c7b4b4ff9811c941b67af802fc4f5c54bcf6a504dc9dca8f1e1b5b06ce733a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
