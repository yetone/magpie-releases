class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6298/magpie-cli-darwin-arm64"
      sha256 "ed0d8955d1b062891b8123bfef8862efb7cccdef624904c7d5500d4bb3b416de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6298/magpie-cli-darwin-amd64"
      sha256 "266f2e6551271f66d3705437868a6f867f0aee5358159d9fabeccc636ab159e2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6298/magpie-cli-linux-arm64"
      sha256 "d5a5e9cafb9f7f5d5e0796138e3a33f2f67ac52bbb55dc1068dd8fa9ca61b958"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6298/magpie-cli-linux-amd64"
      sha256 "da8efd156b5f6673ccc62cc1c58bf9021f1310016e4c0f2cc85ecbc8eaa71a5d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
