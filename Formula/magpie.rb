class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6464/magpie-cli-darwin-arm64"
      sha256 "f55daf610f0a9f5da94f673b77b2613c08c4404d1016df6de5a81a389b4eed43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6464/magpie-cli-darwin-amd64"
      sha256 "a535024accaad0e154cfdcc60b14d4742de0c5c9176cfaba28bc35f09079e738"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6464/magpie-cli-linux-arm64"
      sha256 "ff9508cacf3654c1bcb94aeed664a05d1d782ddf1b01de1a438887951a2577c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6464/magpie-cli-linux-amd64"
      sha256 "195757d89ad456458a3fd8ffd32aa2b89846c68258d537f4a15aa1e18dc6f089"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
