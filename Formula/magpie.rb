class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5266/magpie-cli-darwin-arm64"
      sha256 "e33db3d1eb52ea22a7eb9e6c119fd00f345b5c86f9a1d238ca3618211db40d8c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5266/magpie-cli-darwin-amd64"
      sha256 "a8023ebfb29d04d3c81467caa4782135e624d7794e916cad365f8a3cdfe63385"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5266/magpie-cli-linux-arm64"
      sha256 "7119feeb0064e3e9091e230819e3c01196a7b927f66ac8ee526b60c065cbc276"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5266/magpie-cli-linux-amd64"
      sha256 "9f0d4148cad5aa975e9cc507fab4614e6fbef05b1314bbe3fa24d1be80101b92"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
