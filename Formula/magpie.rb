class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7582/magpie-cli-darwin-arm64"
      sha256 "0715aaa2d337bec8fcceba13ce196a79e140f3bd7bb1aec0d24cd23d84badaf3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7582/magpie-cli-darwin-amd64"
      sha256 "3aa86e646e312d7283b4da9a6bacf93b1c555706c2cdcb6b89545213291a6bea"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7582/magpie-cli-linux-arm64"
      sha256 "1e2dd685b5ce7aedc675bcdc0c324a2dca46729c750cdb1463d75280e6a0e92e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7582/magpie-cli-linux-amd64"
      sha256 "387743a36cf3809a613b43074678cd011aad79b1968d6f9f24f37c70181210f6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
