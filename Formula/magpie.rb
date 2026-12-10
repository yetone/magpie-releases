class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6108/magpie-cli-darwin-arm64"
      sha256 "98a7d3c4ee9b42deb06f864a9666c2f1fedfabb3df26f2953c30dd8be9f1f80d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6108/magpie-cli-darwin-amd64"
      sha256 "afdfbd0ed4a6f2e4526f07e9add897694bcab36533f0d294387ed8f122bf6eed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6108/magpie-cli-linux-arm64"
      sha256 "34c32aec85c258a2125e3f6e2152a082b414fa24b2ed8221450ed251c35e4c93"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6108/magpie-cli-linux-amd64"
      sha256 "9c9ab499b46a9108b6ddb17e9b09b2111cf9535fa1ccad782e0e9e01aa2ff649"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
