class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8154/magpie-cli-darwin-arm64"
      sha256 "5c046a98539d43a1d3b76e9c06bb228b9e872857f9b05b23a0b8cc33cb4ca5ab"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8154/magpie-cli-darwin-amd64"
      sha256 "22a02dbed4da21998e5e39ff04b6e52c84ee7c22bde8d5ecc6f9696ca222b7f8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8154/magpie-cli-linux-arm64"
      sha256 "c6360d2f4197cc60300c7f585ce2bb84da76776db065e5ee29ba8f04513565fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8154/magpie-cli-linux-amd64"
      sha256 "8bb173b734163bb015f256d7384838c8fde4db12e2faf8ea59cd309b8a3ae56c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
