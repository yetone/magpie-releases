class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6943/magpie-cli-darwin-arm64"
      sha256 "5466d8d6bec86f7f8e2cc3714737947ca4db6031f02f8a3d85d00c629253538f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6943/magpie-cli-darwin-amd64"
      sha256 "e860d9f6883075b28c8a2048ff5447d2d76a1c8f206faef40a38c7173b176d91"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6943/magpie-cli-linux-arm64"
      sha256 "8762ff6d6a7a729390929c3995900d26a0301c4357629905aa46dd2fd706aaa6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6943/magpie-cli-linux-amd64"
      sha256 "01ce298dfedfadc149cfbc81baf8c1c43377a6ee03c161bcec54c3f73196c045"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
