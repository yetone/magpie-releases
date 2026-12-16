class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6615/magpie-cli-darwin-arm64"
      sha256 "30e73c5ec6e0c5d8a5ac159def7e385995fb9ecdaa00ed96124af9aaf17b81fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6615/magpie-cli-darwin-amd64"
      sha256 "8452b8ecbd1f1da07cff296643ceca75178c3640f9d2f6f847d7f95aedf588f2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6615/magpie-cli-linux-arm64"
      sha256 "d10b26ffbff0290f2fa1394ccb8dac1c20ea693a7b323d89dbfb065378c8ae2d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6615/magpie-cli-linux-amd64"
      sha256 "94167bc116ca145005b2607fb9796660a03537a6d0276412ce158cc2232b4a72"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
