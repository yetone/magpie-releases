class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5998/magpie-cli-darwin-arm64"
      sha256 "77ba2fae3d3bc9d682920fe29ab8c01774cf55645061963d31f1f1372ceb0d23"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5998/magpie-cli-darwin-amd64"
      sha256 "422c670c27428af3466a870b31b845447bad698be84a2924f501e6228fef6e30"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5998/magpie-cli-linux-arm64"
      sha256 "0310abde0b52ff1b9db40b07b0ef6d7f0c6685e01f8a9bb40ca20902d6f60771"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5998/magpie-cli-linux-amd64"
      sha256 "66a564d5b654beea4f84fb3adbf6e539c9161fcc225e3c27a094ed41f4c1c979"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
