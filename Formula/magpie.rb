class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6223/magpie-cli-darwin-arm64"
      sha256 "37747e7286aa357ef0a7c2c0b1b111729fedfe4155f2a579291f7d72eed2d946"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6223/magpie-cli-darwin-amd64"
      sha256 "5a9037054fe3737f4118ec6f2ecb33dd52ec78e3cc3db56c52109847947d25b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6223/magpie-cli-linux-arm64"
      sha256 "a429198b2f3ff28708680e002d9c9e69a518e026ffaa3e4bb912c1ff1472eba5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6223/magpie-cli-linux-amd64"
      sha256 "b575326eaabd89ee73163a7a3c361a18d0dd30c5e42f0c8215cb0f10c4677442"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
