class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6207/magpie-cli-darwin-arm64"
      sha256 "f2c34e97f96088492f1ca469877d4f6a49d29d6e06483852a96fe297c03ece9c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6207/magpie-cli-darwin-amd64"
      sha256 "064c63a85c2154cb858dff65f16d9428fe59e25df73c70742fe35c197d3473bb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6207/magpie-cli-linux-arm64"
      sha256 "abcff6ce5aa88c522c99b12f65943d4e072ecdbd5f5c268a7f8ed0cf4d1d811b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6207/magpie-cli-linux-amd64"
      sha256 "4e0b40ca2baad8847570ed79bf9cf1b55ba1ed8342acddc3249f9ffce824beb4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
