class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7577/magpie-cli-darwin-arm64"
      sha256 "62c1c1287125f80aa238dafe515e0f59fd2f6f6d9f9156ef226e11ae66a772f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7577/magpie-cli-darwin-amd64"
      sha256 "ca12d6a91e93435e5339d69de556ad3c28d536058cc60ee966676283b562a879"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7577/magpie-cli-linux-arm64"
      sha256 "64807d9792e385c667821b69c747a45c9ee1beb6574a23de19ca39f4c794c419"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7577/magpie-cli-linux-amd64"
      sha256 "e6ebacc1e6b99ca7414ed3d66ad4c5a4a0c33a6b5216bdf43bf486685bcca8e2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
