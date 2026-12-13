class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6390/magpie-cli-darwin-arm64"
      sha256 "d1b7831d106d01329b59588cfabea44c1801ec89253e30ff7c42f2db00f08609"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6390/magpie-cli-darwin-amd64"
      sha256 "908bb3c51f4fc18ff5693c89db31dccd2c883ba6cf08a60a8ed8f42d6193befa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6390/magpie-cli-linux-arm64"
      sha256 "64754adcff8b61f158cf007239f9eb7581a9fdf01826658fcd5bf8540add33f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6390/magpie-cli-linux-amd64"
      sha256 "2462e00275bfec59d9c5a4adbeb6d811cb0495367b13ff6f5501ae23a2fe24e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
