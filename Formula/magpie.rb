class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7213/magpie-cli-darwin-arm64"
      sha256 "ea65789beeebcbcd42572973264ba12919b870bba0472f11dc766e514646eb5c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7213/magpie-cli-darwin-amd64"
      sha256 "a68d4a673617b70769a986465b3f81313ae4a588d004a1d7950c45bbc74862ff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7213/magpie-cli-linux-arm64"
      sha256 "5cf3753bef33ece3abe4a7a4fecdde5aff7a6f4654141b6bfd6f4f3e385e76bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7213/magpie-cli-linux-amd64"
      sha256 "b92aa8435e9d77df8d5acde2be605c07ffb92a5f4f3bf07d557c7b5b83f1ab35"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
