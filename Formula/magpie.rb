class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6367/magpie-cli-darwin-arm64"
      sha256 "115298a91d244f584bddc3aec8f141ee29d853f1374f93c8d2c9e824aa80f38f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6367/magpie-cli-darwin-amd64"
      sha256 "4f74aa8fee2f717e7368caade0b8d0657a182972830009c3218ea724756dab9c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6367/magpie-cli-linux-arm64"
      sha256 "0e4088d8fae8976cc15d4354b11025f074d727b2a3c0c3623c671dd92c990097"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6367/magpie-cli-linux-amd64"
      sha256 "d7793efa7632421a88cef44676ebe31db1ffd4440eb163215961f97854260695"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
