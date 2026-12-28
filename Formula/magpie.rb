class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7934/magpie-cli-darwin-arm64"
      sha256 "9ece6b27b344f74483aa7ee1ab85ec61a983b1a10bc6881c15c8eabd6fb11a6b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7934/magpie-cli-darwin-amd64"
      sha256 "af8fdbad1fe2753cd44e8c9418c162fd99c48cde6d95e5179f4baae179073618"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7934/magpie-cli-linux-arm64"
      sha256 "affd8e7a81a2e9015605e3d62573ab28ccaa93b1b1e27a270ab41e6ec282b96c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7934/magpie-cli-linux-amd64"
      sha256 "385332c8e913803a2103593b576a0f1ab27a2f17cb51d262de8a9d9834b081d0"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
