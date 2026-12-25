class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7599/magpie-cli-darwin-arm64"
      sha256 "2bb98c2e3512dd6eae697061e3ed66ec72cfb0780bf5f02727a5a5b7ad30fe13"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7599/magpie-cli-darwin-amd64"
      sha256 "f9dfee2a69584b4f08f674876a73f3d6e58b5ca0fcb89e36fdd5bfaa5a994885"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7599/magpie-cli-linux-arm64"
      sha256 "84a0c2d8f0d7029b6df258786c532e9b862d27997df15756c5c36d16a286a214"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7599/magpie-cli-linux-amd64"
      sha256 "58a0cf60cf728054bc2748d8dff9007de82f2a68e0552dd705fd5ff7827841e9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
