class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5239/magpie-cli-darwin-arm64"
      sha256 "93881a62f3baede0840051e10e823ef7c8de756edd0b641be3dde11a0b624bdf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5239/magpie-cli-darwin-amd64"
      sha256 "d712df25042ce58635f42f729369fa669683e06941103c8c9d506d80700f031e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5239/magpie-cli-linux-arm64"
      sha256 "dff1280958667241323a88177a391df592c35c30c6089e94d10423edb340a098"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5239/magpie-cli-linux-amd64"
      sha256 "4a9273a2f8152ec08b2041cbbafbbbb5d127ae727182b2938084d2adfdf80c5b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
