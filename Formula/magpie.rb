class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6730/magpie-cli-darwin-arm64"
      sha256 "cf43f8a89381b1baa8fbdf68bd3df672bb18e0cf3e3d7489002fe34d8e585de7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6730/magpie-cli-darwin-amd64"
      sha256 "9db215952adaacc69fbcd358c2d81c76a74bf07805922b6d5adaa6664af31f60"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6730/magpie-cli-linux-arm64"
      sha256 "62f4cfb66fc6c71619e58a14215fc9cd9d1952b9685d822269e2357ff23f53c1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6730/magpie-cli-linux-amd64"
      sha256 "500a621c31b362c84e7bc484e36d7fe0dd2f61cb9c890b2827f18c8994103f77"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
