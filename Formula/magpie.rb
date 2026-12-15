class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6534/magpie-cli-darwin-arm64"
      sha256 "ce7e531dfc714af31726e7e21f9d01072fab786ab41166ceee986dacdc6bfe3d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6534/magpie-cli-darwin-amd64"
      sha256 "5aeb97142c324154047d3dcb7b462b537d6899fec6a9e97b99e274aa4e7346ca"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6534/magpie-cli-linux-arm64"
      sha256 "830b295587f7f1717b5c327d6422fcc426f698d72a8edffe4a25b10380e256d9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6534/magpie-cli-linux-amd64"
      sha256 "d836ca66d0db09ed14d1ade8dc2e4a88a5418e339078582c78c384464e63867e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
