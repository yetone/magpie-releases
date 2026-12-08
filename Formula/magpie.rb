class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5931/magpie-cli-darwin-arm64"
      sha256 "546a6ccb3a347f74f5b729a92641197275dec4288af9cc71ec1e2ee6a3b73e78"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5931/magpie-cli-darwin-amd64"
      sha256 "b9f7b2e6835cc4ce9f53c4999c031d5ac29b5aec04d5dbbf509953d54d918df2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5931/magpie-cli-linux-arm64"
      sha256 "6e09336c9c68db9d76441eb7d0294183b6251350bbae6d5f6cecc6a563b81ac7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5931/magpie-cli-linux-amd64"
      sha256 "78fc704c1101ebccf713adb60cf9002c6b1a8be4d84d7b19d4c948c8b5f47d04"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
