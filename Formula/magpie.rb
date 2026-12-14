class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6431/magpie-cli-darwin-arm64"
      sha256 "7ee5023ec0a6f4a2013f4bd4b32cb0adad14a9065256f800f892a8a2ce6f3453"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6431/magpie-cli-darwin-amd64"
      sha256 "64ee4f25854db5caf5c6cd69976d012c1c05b39c00f94e4da717d65c7f9f224d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6431/magpie-cli-linux-arm64"
      sha256 "24951d18e98e1f8dbd0a0b5c07727a47a9ce7895e64be1e291ecc64a7539fb09"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6431/magpie-cli-linux-amd64"
      sha256 "493605eecdb9afcfcc1b669e0e1fbba7ca5f8134dce904f8edec73db66d1754e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
