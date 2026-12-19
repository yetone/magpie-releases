class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6844/magpie-cli-darwin-arm64"
      sha256 "4be76bd654fe4b945d7f0a5b8a09cb46e0ebcd36d0d5a829c3d3cbe1528a9a99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6844/magpie-cli-darwin-amd64"
      sha256 "71522353d0fb73e6367bc78bcd55b3017497c3562311250042ae0331d2c3bed7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6844/magpie-cli-linux-arm64"
      sha256 "1935177993c043038185a116996d802ead067cda24d0495dea3a35f88c3a092b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6844/magpie-cli-linux-amd64"
      sha256 "dc1eb7f700671319cbabcd809c0d8d830c9b9eaae64daa38733f1d70fa4ae1ed"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
