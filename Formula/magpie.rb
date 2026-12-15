class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6530/magpie-cli-darwin-arm64"
      sha256 "4130a4d01e67e36de98ffc0be8dd538137cffd6e2099d8608aa535c7b4e5c61f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6530/magpie-cli-darwin-amd64"
      sha256 "907fad742c3294518801e14d1c40d5eafd4ce77940f4b82ec9782c6851440883"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6530/magpie-cli-linux-arm64"
      sha256 "4f064f66b3dcdb342d7bf77ba181cf06e233ef461bb8134c7d7e78c8c75abf44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6530/magpie-cli-linux-amd64"
      sha256 "bd6afab162bb54323d089b56d84e35d03e5daa53c680622256c1b15b1c7fdfb8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
