class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6849/magpie-cli-darwin-arm64"
      sha256 "44897974241624e384f89848b416a4a04cc8cecc6aabe2e461ee783169879d07"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6849/magpie-cli-darwin-amd64"
      sha256 "4a67ed07566dec463dea18687cc271a20ea16a932ef55ed379c6013a404e8fff"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6849/magpie-cli-linux-arm64"
      sha256 "8de56c3a56020f9715784617cff996d24662c8b6134253a19ba4d9a8373386f3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6849/magpie-cli-linux-amd64"
      sha256 "a90150a8bf878e17b52c25dd25943b5291c93b3102a9ca9a6c53c5ecfed004c9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
