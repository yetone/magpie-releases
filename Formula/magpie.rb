class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7453/magpie-cli-darwin-arm64"
      sha256 "99d63e6e0ee8bc58a6b497d77c40d3baa254cf5924ddfc3cfc54cb16be1151e4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7453/magpie-cli-darwin-amd64"
      sha256 "2897febbbe1165063637c7418f3164278631cd9ddf1cb29efc3d1d3f378873b1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7453/magpie-cli-linux-arm64"
      sha256 "bfe09aa573c0ed078fcbba5a5e5b33bc8d24cf260b7a9c74c35a9aa83aa29be9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7453/magpie-cli-linux-amd64"
      sha256 "fec68693597f2d41fb32e244e8083ab2be2aa85123bea8a1553a5d07930cd78a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
