class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7108/magpie-cli-darwin-arm64"
      sha256 "7988422f08e27e92aeb7a2ac9509bfc4e1f478b4365c38e129d9065aaf08d85a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7108/magpie-cli-darwin-amd64"
      sha256 "0b1d6d0da03642f5a944a3bf2f7b5cad76efc6ac505b9626b60c9067403e79ea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7108/magpie-cli-linux-arm64"
      sha256 "a344411b63df0cec5b048bb909d6b580fbbdad63bcdc201815fe784ca1f1c6d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7108/magpie-cli-linux-amd64"
      sha256 "8637cb564bf814222b2e79a6e4a5765b78561938ef0e3695ad42d7bb765c1f16"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
