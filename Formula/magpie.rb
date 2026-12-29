class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8036/magpie-cli-darwin-arm64"
      sha256 "348904118ce8993ab2b623a00537619f0128d5380c39144eaef0946c48a6dff0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8036/magpie-cli-darwin-amd64"
      sha256 "f4e5c0ee5160e4deeab72177862a3d867a6f4001dc30712956823fbe9c0a2c01"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8036/magpie-cli-linux-arm64"
      sha256 "dcd5dc48b1b8b892903d4bf074e4324f0de89c09717e6901b0b374a828d30e98"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8036/magpie-cli-linux-amd64"
      sha256 "fd0d3fd10acd85742487af0e412b36243aeec717202a2b9c85e7a269a2d1f791"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
