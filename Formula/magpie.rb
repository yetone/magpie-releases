class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5699/magpie-cli-darwin-arm64"
      sha256 "4d05093096d6dbcc18057a4d49a1150f9bec7db7493c05f3d69c71c5ddd328a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5699/magpie-cli-darwin-amd64"
      sha256 "def05d84342a5e24a9c4214e482098ab5db12d7dc0ecd968d1608aa293e8b1ef"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5699/magpie-cli-linux-arm64"
      sha256 "6fc220d3cdc9e29f3bd4b7eaf4932ea11f83fa84e3629183d22ba8334a2e86c8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5699/magpie-cli-linux-amd64"
      sha256 "aafff1e16df1b11115c85cdd43d0183c987a04119efc68655491d7f60cab63c9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
