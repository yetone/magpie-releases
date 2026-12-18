class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6691/magpie-cli-darwin-arm64"
      sha256 "150a9b1a4502e895ec1d7371ae6090c9a31307f6c55d4f2de76ca50814777347"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6691/magpie-cli-darwin-amd64"
      sha256 "6cc22a73b5ef4c6912a77b6052db5cc2de986d513481562557908a0e9e30d347"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6691/magpie-cli-linux-arm64"
      sha256 "8a2b233a431e7337a44efa2d85fa5bea3541c09b871b12bd471977dd4aacc7c6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6691/magpie-cli-linux-amd64"
      sha256 "d9ee5d6e00645fd64598baabbdbf4b14be45af84aa08e5e7281991944650741c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
