class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7562/magpie-cli-darwin-arm64"
      sha256 "f5cc68210e0428790386929a66d79fd17d1fbadeb89dc1dfcfb629d3bd15bf72"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7562/magpie-cli-darwin-amd64"
      sha256 "5f8751ef59a924b1f75a2aa05d6213137417ce57c716dc94813de6f5458fac66"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7562/magpie-cli-linux-arm64"
      sha256 "fc886b3a72506be72c316edb10835d5d845a879378d082b17b8e8a50cb0f5fd3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7562/magpie-cli-linux-amd64"
      sha256 "8c0b9932a08872352b834b93de6910b75fc9f9fa37afba4e350a43e47d83c6dd"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
