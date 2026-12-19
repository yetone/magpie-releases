class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6767/magpie-cli-darwin-arm64"
      sha256 "62d1b6f717ccf28f8b20bf52754e2cc5f55e80e049d020a90fef5f2f1985af07"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6767/magpie-cli-darwin-amd64"
      sha256 "4b5f9043cd7605a308ed832a8c1997f15367fa15eb6879a70c9e7632290e79e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6767/magpie-cli-linux-arm64"
      sha256 "c29756b299445a9cf1dfd19c788c21df2f71edf76d378faf9165b5eb9e3c0fce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6767/magpie-cli-linux-amd64"
      sha256 "840d2482c0311aef590d2b694816c87ad955f89f40892b2aec79e20bddb00791"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
