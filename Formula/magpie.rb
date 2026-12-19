class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6797/magpie-cli-darwin-arm64"
      sha256 "ea9dec3003df873a92d24f98e29c34f1bcfd040e4fbd150f516fbce62fa5bbb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6797/magpie-cli-darwin-amd64"
      sha256 "024ee097071f1bdf5b85af92f6c6e952c3e18260bb39c111f688d34bd02a7138"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6797/magpie-cli-linux-arm64"
      sha256 "06b29228e03fe6d7db72ae22bf1ac6c7b5de957570ba6a58d6fda8f23e43c0d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6797/magpie-cli-linux-amd64"
      sha256 "a6e7b46721c7b509ec61e11f5c9c8543fb573131497ebe735776847d8088afaf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
