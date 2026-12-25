class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7657/magpie-cli-darwin-arm64"
      sha256 "bcce22d23263b5f261cc85ab412f161e64cf7f189588da207f612e7ab037175f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7657/magpie-cli-darwin-amd64"
      sha256 "45728c67781a0bc90b46e254b1b92fdcaa14eb869b7b489dc99a1de514845b38"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7657/magpie-cli-linux-arm64"
      sha256 "8b8cb90c3ec7b943a41662d29ed7b4570884d1cd730c22d1f98ceb308aee1569"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7657/magpie-cli-linux-amd64"
      sha256 "10a3bc507627b22230cc2f01a12044e2cac2003b7233682faf11a88357e12264"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
