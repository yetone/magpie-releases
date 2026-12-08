class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5968/magpie-cli-darwin-arm64"
      sha256 "22a7e93a4b55c514912dfb8b655f4b12db16a7c5ebd6bcc3f9ff226983d0b38c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5968/magpie-cli-darwin-amd64"
      sha256 "fabe8d47827dddf6a063da7ed20a01b594777a402a6c4df092715e9577ce8e98"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5968/magpie-cli-linux-arm64"
      sha256 "a74cd33a0a7d135f364bf0a3fd25a3d48e2ebb2d67596c7a6b1155c10527e1dc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5968/magpie-cli-linux-amd64"
      sha256 "ed446061baf296aa8643d462481e1d5cccd7e2a2c47d2c49b83816509b029f67"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
