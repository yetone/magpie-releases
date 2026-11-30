class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5138/magpie-cli-darwin-arm64"
      sha256 "68598187b96bde10c29cf52fab48fa4a1a3479b82972fce6fd820f6968f1986f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5138/magpie-cli-darwin-amd64"
      sha256 "986db8ff0a521edd62a3bf36b48fe3ada700e7a873be5c3ba774c763b97b02ee"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5138/magpie-cli-linux-arm64"
      sha256 "41631d842372f977e0b964a861f83b0efa53613967fcf75579428fd06e4e8478"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5138/magpie-cli-linux-amd64"
      sha256 "68f758611f73da15d66f7d6b4983daa3d564dbac7e8c637db96465b989195387"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
