class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5231/magpie-cli-darwin-arm64"
      sha256 "a61fe56ece33c39551212c6a0978a087264680baef4d34ed5ac8127fd3e7a514"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5231/magpie-cli-darwin-amd64"
      sha256 "28a07e921013218d48b8f1e9dd08d52dda1d3d6a9d65dc6859ab3441aac262c0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5231/magpie-cli-linux-arm64"
      sha256 "1452abdf1097ce299b87a653491939539f131258edbe29489e36faf77c2a8fce"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5231/magpie-cli-linux-amd64"
      sha256 "97f8e594f6df0ffe9ee327dcdaf672c849c346d026e5bc8216a63e9e1c54a5d7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
