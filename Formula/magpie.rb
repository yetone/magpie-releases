class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6112/magpie-cli-darwin-arm64"
      sha256 "abaa8d406db740fb9c3434adeb8e29d8a868548c2d12db96453e9653b2864b97"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6112/magpie-cli-darwin-amd64"
      sha256 "4f3986c654e634c79c8aefccf54bd31b18a8902a99c60ab13d5c452f4d8182cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6112/magpie-cli-linux-arm64"
      sha256 "e025194d35f7460acf118c6be9322918fe9ed7b7747f201fa5b0e32e14e1469f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6112/magpie-cli-linux-amd64"
      sha256 "653ffd877e3c4c9e1b4a829ff0c9e7ee56f30f1808c61c5065946903b2e1bd21"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
