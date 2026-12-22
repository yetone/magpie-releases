class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7089/magpie-cli-darwin-arm64"
      sha256 "fd111e61901cdbe9d02b8fe17dc4137270832f545c8cb1737d851aee460a3574"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7089/magpie-cli-darwin-amd64"
      sha256 "c25221d45986e29014ebaae44c5e4a219e864f74b1c12abc00c3059684c09246"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7089/magpie-cli-linux-arm64"
      sha256 "8acd61f243fe41f24d6aecc3f5bb23d2794b02d5662f1671ff212feb9e9bb67c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7089/magpie-cli-linux-amd64"
      sha256 "a12f2e33750768460fdc8f7108dfd4eefdde46e2102be038249594c85cc699da"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
