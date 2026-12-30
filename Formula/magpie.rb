class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8089/magpie-cli-darwin-arm64"
      sha256 "ab33cb3e4d240ef1b8bc157e364db4539f4df7cf1240f6d101d39a84eb8e7dd1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8089/magpie-cli-darwin-amd64"
      sha256 "dcd4e5f435e80903792baf9304916a987e2f5762c4daa172cbc363f14e74426b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8089/magpie-cli-linux-arm64"
      sha256 "8c0363e5c50e7086ab59e2c24b1897c2209bb1f01975cca6eb19f5325b3185dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8089/magpie-cli-linux-amd64"
      sha256 "b65dbef0bd4531493e49e7903476807600a146cf25e27aa918553c92d3190e6a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
