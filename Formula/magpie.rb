class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7534/magpie-cli-darwin-arm64"
      sha256 "0ad6a67e7157801eb21255126d2668b884d4c73c51d19bea3e6004d151fe446d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7534/magpie-cli-darwin-amd64"
      sha256 "2b1eaac4ea3265add5de63b02128cc2a3d7475d3534398ccc0e52bd84f4e82ae"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7534/magpie-cli-linux-arm64"
      sha256 "5e2210bb9c96ed6562097caa360fe47c15054bd1f1573d72b63dd346fc726ea2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7534/magpie-cli-linux-amd64"
      sha256 "de8b1822aa662b7516483654694eb6d2d8dd05c2e4f76da602662a1385727858"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
