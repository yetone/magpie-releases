class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6557/magpie-cli-darwin-arm64"
      sha256 "3c42f12b84f476cc64a1741befeb8e1f98deddbd7b2d78aa458df6a8d3922f9f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6557/magpie-cli-darwin-amd64"
      sha256 "e42c0f820903d94269d6c002a4ab6d81a25de561f2b333c8ee51a7d99c6960dd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6557/magpie-cli-linux-arm64"
      sha256 "5396a1bbf88440cdecbeb583162ca0b1c7f2b5ec959df7a475fdc417976cde92"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6557/magpie-cli-linux-amd64"
      sha256 "984da345b5c6f0c786d65a6ce03396c1934c30dd1452864ce437d397da6e8e15"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
