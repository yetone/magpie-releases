class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6988/magpie-cli-darwin-arm64"
      sha256 "fbae95386db1fed0116e5c7f0c8761660991bbac7312cf8740d54625cf715461"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6988/magpie-cli-darwin-amd64"
      sha256 "042bb83e00ac30ab30ba3ebd9ddc7f7af5246dad27a6d45a00e689d057526741"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6988/magpie-cli-linux-arm64"
      sha256 "2b9dddf30d9d2b8ec3650271a895d4f12cd0e13a49c4e8c1fdc9094f14706467"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6988/magpie-cli-linux-amd64"
      sha256 "4213d1b3ad0545cefb2ca98da764a6a7447b3b7a5b0a0f8375b1c172ce754db6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
