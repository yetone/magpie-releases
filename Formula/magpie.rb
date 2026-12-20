class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6902/magpie-cli-darwin-arm64"
      sha256 "69676b963e9873c0d64a0d88e812098ac1aecf9452259ba932714ab3f89dc9a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6902/magpie-cli-darwin-amd64"
      sha256 "838013e82a6d4f754ed5b565c69a22f89d646ceaa69bda85625eef57ff9a7f29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6902/magpie-cli-linux-arm64"
      sha256 "464d1ab09fed6a9181b4a09bdb1aa9d8230e49cae69a51b83486c8ad53c83306"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6902/magpie-cli-linux-amd64"
      sha256 "9c05c9720ff6c94e81fd2ddfff7866ffabe21954c6cc9b32f9612e4ae1e51fb6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
