class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8237/magpie-cli-darwin-arm64"
      sha256 "2f1059eb8cf08ed95e96aee1656073466520d5fcb255c8b8a87aec36e9ec9e70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8237/magpie-cli-darwin-amd64"
      sha256 "0345abc3b8e6203bb1fce38fdd381722ba49c4b9be21e023f9095741e45a5258"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8237/magpie-cli-linux-arm64"
      sha256 "d2f257f4952d1c26e252e30ec9f7feb1a8d555ca5a4a4c9d88bd997487de6ccf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8237/magpie-cli-linux-amd64"
      sha256 "2c0cf9c68dd0f1a190cf5e6e265f8183d5d28272f6d8294c650cfdf344e4818b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
