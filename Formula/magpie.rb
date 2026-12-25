class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7579/magpie-cli-darwin-arm64"
      sha256 "dd3c7cf4c775792cb5f21ac9a4267b97a6cfb25b79671527fec18a143827979b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7579/magpie-cli-darwin-amd64"
      sha256 "0ed17553dc7d135820ea958aaad29ca844e4332e7d9e1a6103d7b1d9b4a43f1a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7579/magpie-cli-linux-arm64"
      sha256 "8a7df5f7e422f988745f3623d921fffb6e6dd633ca9368bd43f15802f2fdf11a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7579/magpie-cli-linux-amd64"
      sha256 "0c4936de7d009bca4e329600496483baf60b52f367de8ffc5969f66be709b4c3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
