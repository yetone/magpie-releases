class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5718/magpie-cli-darwin-arm64"
      sha256 "2fe22c17aad6dc08d15d6a6ba7564a7b6ff4453e491ec31b8cce3e0c90ff6035"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5718/magpie-cli-darwin-amd64"
      sha256 "4463744e7525b6b9feeecaa45e733fe713d9b395372c2a7d5c858eb5cc8645eb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5718/magpie-cli-linux-arm64"
      sha256 "9e5df09c3f95bde40effd941aee0c0491ddf4b3420a16064766c5caff70a09a6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5718/magpie-cli-linux-amd64"
      sha256 "b6ca37bb08776de837c5b05168b3960b50703be1e9f4e6e908a021b462175565"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
