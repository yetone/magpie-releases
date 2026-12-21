class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7019/magpie-cli-darwin-arm64"
      sha256 "460992b27d5b0719c8a79652ca47ace9d1effa45f3de9ede491a81d48f6f742c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7019/magpie-cli-darwin-amd64"
      sha256 "efc100163f56c6bc3658173a65a6df00d71ea5abe2b2a278da8aa6b7333c682e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7019/magpie-cli-linux-arm64"
      sha256 "9b2ccf3f6fb7e5c22aeb3fa915b8fcd997baddb1c988f95c670ec8abe299ebe3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7019/magpie-cli-linux-amd64"
      sha256 "11f3c88f26144510201737c1eb0a067a79bdcac45d59d4e57e7de54afa200ea3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
