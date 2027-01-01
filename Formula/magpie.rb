class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8226/magpie-cli-darwin-arm64"
      sha256 "c8d68ee61d6742f5a9876ed2586fcb455024d3ba6fc35813c6e4f4b20a1fd2b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8226/magpie-cli-darwin-amd64"
      sha256 "237efaaf7959341ef2e0e675e6e6ea1d511ffb3c397048d335cdc4e33d60ecf2"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8226/magpie-cli-linux-arm64"
      sha256 "b5dd3d68bc5587d2062bca2fc2c4c19c7a84861c696ff69d7cc2745e7f4f9fe3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8226/magpie-cli-linux-amd64"
      sha256 "f519906e806d5ba05ec42fc4f7c29f6db37c69072e7ee5a5a7e1d3ad3b43dbab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
