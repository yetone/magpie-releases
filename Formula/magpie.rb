class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8271/magpie-cli-darwin-arm64"
      sha256 "e8c213d554d57c85c553acad091aac0b2da7c2e88d9fbde15170ea48b192481e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8271/magpie-cli-darwin-amd64"
      sha256 "105b7be4dcaba1d869ff151faf186debaefc40d23aa259dff893157ab389eb34"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8271/magpie-cli-linux-arm64"
      sha256 "7010272911f0bc6b067a07c578e85a0f9eb159e16e5769f5e364aa44f0f6ee58"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8271/magpie-cli-linux-amd64"
      sha256 "0e7c990fae4e788caa356ed049bcacc87c9d706f5d31cf253619dbc5f85637b6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
