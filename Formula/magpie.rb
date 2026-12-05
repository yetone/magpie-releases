class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5746/magpie-cli-darwin-arm64"
      sha256 "63dbcd1d271d7ca7de0220c9542ec86abbecf45b8addc508de8bb85491cf99cf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5746/magpie-cli-darwin-amd64"
      sha256 "fc718e1bfa247184b7b3f41311de837feb60e517df468a6942ddc19c1c581568"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5746/magpie-cli-linux-arm64"
      sha256 "abc5f206049716f1c611b1228ebfbef0db465e8b67de47101e00cdfc7724c70f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5746/magpie-cli-linux-amd64"
      sha256 "6e252baf294a7acd13565021a655c5cb08aa43b09101175614d214a8922dde17"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
