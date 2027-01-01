class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8203/magpie-cli-darwin-arm64"
      sha256 "c63654d56615924db2518045c24349f4f3a043878d18d65e6144b61b9e0d214c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8203/magpie-cli-darwin-amd64"
      sha256 "49e0b78c538c141971ddb2443ebe036e4362ff12f4997dae1ee390e34818a205"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8203/magpie-cli-linux-arm64"
      sha256 "4e02b8dae89847144e3e12086ebac81a3611dc074a9d7f008ce69e402752bc45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8203/magpie-cli-linux-amd64"
      sha256 "b84963ea21405c64a92ba2bbcb7549963793da688077aead7d8f7f8dccfa0e93"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
