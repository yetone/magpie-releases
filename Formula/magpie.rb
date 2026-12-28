class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7897/magpie-cli-darwin-arm64"
      sha256 "b8e722460135254a9d8ab037fe1dbdae76674a913958dbad94d6da61e8710988"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7897/magpie-cli-darwin-amd64"
      sha256 "fd2f6c6dcb32ead7e8c1026e67ecdd3caa5eaf01008e6f20912652e7cc9f0a3b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7897/magpie-cli-linux-arm64"
      sha256 "e3fe879e397bc98814a92146bd6255db2ad622f53460d2e281c7704f8b8479a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7897/magpie-cli-linux-amd64"
      sha256 "cc0d77a6a7ce4ded8d98188e05e9cd344d18c989b9555de855019bcabc7f4277"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
