class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5739/magpie-cli-darwin-arm64"
      sha256 "3d7ccf11de499de66e16f031ff5371e01d0f986356dd8f127e134207a156ccc7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5739/magpie-cli-darwin-amd64"
      sha256 "ccc6bde6fb65fb947de66575513afff4fc230024aba06e18f5648c619662f0ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5739/magpie-cli-linux-arm64"
      sha256 "15ada393e397a6d3e1288558264696bd54a3024c85aa8dab47fc1d3335439984"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5739/magpie-cli-linux-amd64"
      sha256 "2363dd438d5fd000bbbee33031c2a7a3e986d911a114fec9cf21a5416b4bbcab"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
