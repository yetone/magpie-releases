class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5648/magpie-cli-darwin-arm64"
      sha256 "3231ce1255f2b3d9bc854fe5b98bdba71b44ed2cc5d5efd7f1dc69ea8b2944ad"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5648/magpie-cli-darwin-amd64"
      sha256 "a50faedb4f80103179130dc274e44e99f0bdb4f96eeac28ac6d0e55d6f823766"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5648/magpie-cli-linux-arm64"
      sha256 "0b11e4b9a14d9e8bebb94e0e12c4a33f1f8d6e9e22972d238dcfaf6efb55e468"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5648/magpie-cli-linux-amd64"
      sha256 "d13e94c445a6dd349e4cc39ae191b5e002ef5c9427fbaf7025670c21e6b3827d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
