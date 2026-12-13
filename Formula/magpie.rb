class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6377/magpie-cli-darwin-arm64"
      sha256 "88122fc92bbdb77918b03add1332378b26580ba4792d6e4a1e9c0c7bf5d3b4a9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6377/magpie-cli-darwin-amd64"
      sha256 "35a3c15f721914e3900aa732ad129c604e7f1893f62d16ee2bd75aa62edd2ca8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6377/magpie-cli-linux-arm64"
      sha256 "27574c0f229fdfd3691438971f28998ab3dc080e05518ba92ad9edda128474c7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6377/magpie-cli-linux-amd64"
      sha256 "237d05aee297a0eff7d4898242a208cc74d3fba4a957d6b0d1eb1b286f0435b2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
