class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7124/magpie-cli-darwin-arm64"
      sha256 "304b9f22e48151788e617953158011eb8d889e9cdf49050264e9e7902ccbbe90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7124/magpie-cli-darwin-amd64"
      sha256 "303f8d0b2c8a3b48bbc9847b3f0d0a235642eb99685b30e70d95964513266536"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7124/magpie-cli-linux-arm64"
      sha256 "d91a9e1acffcd4396e983accd2e887671ce7c26af837cb727a658d1304690e0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7124/magpie-cli-linux-amd64"
      sha256 "705df462f1f865362dbeed7abd0bff48a25e05031935b982c7ec7f836201ce64"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
