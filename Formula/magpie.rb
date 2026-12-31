class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8134/magpie-cli-darwin-arm64"
      sha256 "87fb695bed2f2ad94cd1d66d49842ed0400b16af9cab9eaa1480be2366ba6bf4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8134/magpie-cli-darwin-amd64"
      sha256 "0f558de1b616fb381ff1b0a7607c9b7d05ccbe4af4d9ac2795c67310f4eb3c2e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8134/magpie-cli-linux-arm64"
      sha256 "8c55d8f39beffbdf756d4477e0a431cfb572131ccc234d5278bb54f3cb69dfd3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8134/magpie-cli-linux-amd64"
      sha256 "aeaa5655c696e41faba45475e96a80e3eea9cdf78ec5012132e154f3d1db19e4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
