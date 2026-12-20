class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6923/magpie-cli-darwin-arm64"
      sha256 "61d39ffe07c548d05f654ba97110cdc3376c4c32d3a0e815d45a4688fb27cc8e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6923/magpie-cli-darwin-amd64"
      sha256 "588d218b72649a5223041ca41f7ea4d43f6b0e332a40e8f7fd8fc303547374fa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6923/magpie-cli-linux-arm64"
      sha256 "071af8acce424059ef70207f00e9ea7f6ab295cac37afa97564782de78455ccd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6923/magpie-cli-linux-amd64"
      sha256 "4b0bf532980209135bd07d9b552d666f1367775baa5fe1d44c15b7ebfd2f8531"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
