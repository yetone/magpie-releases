class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6261/magpie-cli-darwin-arm64"
      sha256 "13facb3b37854d545c93f4eef4820e0c51002740c130ceea8fe24e83cf3b698a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6261/magpie-cli-darwin-amd64"
      sha256 "cc004b15133a479041a5d2d7f79e49d1ddf7f05cfb34cb06a835379097ebc754"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6261/magpie-cli-linux-arm64"
      sha256 "49b3ff907c45d32cf83929dba9a7d24534a2cc420a4acc301a1b694223656724"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6261/magpie-cli-linux-amd64"
      sha256 "cce62c8560f79dc636191ab4a91b3370e6ccc35609406c502a20d9d827a1ca10"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
