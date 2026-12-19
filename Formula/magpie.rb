class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6780/magpie-cli-darwin-arm64"
      sha256 "e0fc72a73cd65636e750d37a8d4971f5fdfffda2fff1cfbafca09136d0ef20bd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6780/magpie-cli-darwin-amd64"
      sha256 "9141a504648ae9c9333a23f04c10ec8779209ad9b9af4b3194d52ae9cd2191dd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6780/magpie-cli-linux-arm64"
      sha256 "5d14089ecb02eb88c9b38001f771e27e778ca82200db2a9b04e8bf19355195b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6780/magpie-cli-linux-amd64"
      sha256 "4e79dd803ca18d5ad1a5510bb76179412377e8f16e64ebe971a8f1d8577664d3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
