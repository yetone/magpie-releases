class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6245/magpie-cli-darwin-arm64"
      sha256 "d9d80eb60664b25367021d2791bb3d341ef568599fd91f2200e56a2433d662de"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6245/magpie-cli-darwin-amd64"
      sha256 "7c45ba8e2b69908b4d59c3341fa63923a11a2c18ad022f6ad3bd99b400246f11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6245/magpie-cli-linux-arm64"
      sha256 "3ef714daab42076bf57a96f67edf1bc48f381d6fad32d6c4e53eb7d6c8f154ca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6245/magpie-cli-linux-amd64"
      sha256 "c25c008bcff86083e6466e81c28edd1ffe1b1c7e167fd0736c38173c2a11f7db"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
