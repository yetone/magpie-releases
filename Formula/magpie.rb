class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5174/magpie-cli-darwin-arm64"
      sha256 "92d97a42a294ae5eadc18e4eba30c9ae144484c162ed9116c99789b1e7066ef2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5174/magpie-cli-darwin-amd64"
      sha256 "fe24d0b00f84101bff9406ce02b4f2bc2f7deb1f12fda356183ad15746e3bb30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5174/magpie-cli-linux-arm64"
      sha256 "8f098bd0e6e73bf440898c1e9160ed4ac4031f226e6b6615c68bc906a1f4d1d8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5174/magpie-cli-linux-amd64"
      sha256 "008930794192dee83d8bbb3298d5b40473d75c903afd05fb7f012ba9cfe1b23a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
