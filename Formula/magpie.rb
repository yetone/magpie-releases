class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6648/magpie-cli-darwin-arm64"
      sha256 "2d2f304738ccfcc991223118f33685b2b0ba6b2e8b56bb1d1aeccd8082128b66"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6648/magpie-cli-darwin-amd64"
      sha256 "b2549568cdb976b7a21109109a1807c7090d3f14025a44c0d4a329622e378be2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6648/magpie-cli-linux-arm64"
      sha256 "83a11fd02987cb265656bf33a3b0e6a17509afc7150b9c565522ca2a5045d25c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6648/magpie-cli-linux-amd64"
      sha256 "08d7f3ac2834461baf9375f20281fe85d1698613361b947f1a5bc3748d44b0d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
