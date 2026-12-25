class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7695/magpie-cli-darwin-arm64"
      sha256 "20e9277d8d19de76030e9e64dc0e4c0aeedffc526b77c5ec27a1f5362a554743"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7695/magpie-cli-darwin-amd64"
      sha256 "8c02d987b4eeecefeec63f6b232c857c583c63746a3a3cf1c801c7afba83d11d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7695/magpie-cli-linux-arm64"
      sha256 "a88369f453cb049bd5405bde8b9535a814a34dbaad8b333690732df86a564194"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7695/magpie-cli-linux-amd64"
      sha256 "417afd98365ad64e7d8e41222a778851ac3e0fdb7169999eb7725f08c5f7555f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
