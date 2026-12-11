class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6160/magpie-cli-darwin-arm64"
      sha256 "372d92822db69036b312c995f99ad8176ad1179574d0fbfd0e98dc3d80c55b22"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6160/magpie-cli-darwin-amd64"
      sha256 "d4d9a44b245aaf2c7f0487d499ff40973275fda587406238f4846362359b7484"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6160/magpie-cli-linux-arm64"
      sha256 "706ca6194c369da8afe3bce40653b18c9ef3f3d3ae16b03ef317b88ba0d5fe57"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6160/magpie-cli-linux-amd64"
      sha256 "3d6ae1319747283e708ead12a7339da438d92d8aa75b3f13c408624d14077119"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
