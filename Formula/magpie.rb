class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5771/magpie-cli-darwin-arm64"
      sha256 "194d364c0293a7afe9e7adb8abbb35439ca3858f986bb08ee3f50dc0b401f1a7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5771/magpie-cli-darwin-amd64"
      sha256 "d7afb325e8a88f1b3d880f8dd8274e88b731e71684c5367ff04b64c31f80b99b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5771/magpie-cli-linux-arm64"
      sha256 "2f8a03896a0618a7650e252cdbfc3c3006bd365678ee2f7f11c99dc2ca3e69a2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5771/magpie-cli-linux-amd64"
      sha256 "552f5c6782a722bea970d57070756a0e60597bb161beaaad68e1295cd4772238"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
