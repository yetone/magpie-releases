class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6380/magpie-cli-darwin-arm64"
      sha256 "808b561d359fdf83dc1a019bdc67ac1d27881bbc8484bc872b782bef69811a8f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6380/magpie-cli-darwin-amd64"
      sha256 "4d23fd818a8bf2fc84756307ef99d00b7685c811c9c790fb2c5e3389ea48bf16"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6380/magpie-cli-linux-arm64"
      sha256 "a515313151b6cfa2b9145fa097ac87340ce362867bdf868dfaced3336fd8427e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6380/magpie-cli-linux-amd64"
      sha256 "de8714c2c4136973664953886296b2862b1e8d08bec8f5eeb9788e5129a9d902"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
