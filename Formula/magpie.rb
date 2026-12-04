class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5614/magpie-cli-darwin-arm64"
      sha256 "feebb114f3fbb7a30bad08b458fc2ca6227befd9a7382025229eab6f2685f088"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5614/magpie-cli-darwin-amd64"
      sha256 "25f8aab748559f73f9f39bae5f24a31e817c82ebb7c0da82b45fd9e14c292b1c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5614/magpie-cli-linux-arm64"
      sha256 "62b92d639fbf5e152e56505d3128a0dcf5caa1be9af74f797009b8cccb02aac5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5614/magpie-cli-linux-amd64"
      sha256 "edd821132ccb86f352d29915b7f701a244a8dc91698db99e34dd1c495a409e61"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
