class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5842/magpie-cli-darwin-arm64"
      sha256 "6368346749eb241d671bda2f8e0dcbf95b9e9b5d1dc37452e1e0c34d864e7143"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5842/magpie-cli-darwin-amd64"
      sha256 "2b133d8eaf9f8b5764d6d4dece1e183e94be481adec1d1f23976203b471da064"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5842/magpie-cli-linux-arm64"
      sha256 "cb2e3fa3958db9f0cfaf440a6391dcc3997d6eaf0205ed1ecae67220f5ee10dd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5842/magpie-cli-linux-amd64"
      sha256 "613103b099b4e9cace2b7c511c5eb593af055342beb9fc07e5d17db5faf307f5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
