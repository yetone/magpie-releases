class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6896/magpie-cli-darwin-arm64"
      sha256 "3f82e99a2c20ce382c9d69c9b90910d746f23eb8ec878c6181d58ade7cf4d6b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6896/magpie-cli-darwin-amd64"
      sha256 "b989a831a1794e54ed95c24f58d48c996ec5cd6991cb495c9fbe21637930fdd7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6896/magpie-cli-linux-arm64"
      sha256 "ba9c37ff51f4f26a3eb03e1206ae6a710279d847a2d5decb49766572c0c83aa9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6896/magpie-cli-linux-amd64"
      sha256 "6548535c05a19d8cafc49783aa03f0eadb45a790d199b7dbcb74a620fd1f370c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
