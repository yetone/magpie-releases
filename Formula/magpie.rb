class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7869/magpie-cli-darwin-arm64"
      sha256 "88bf6d62415301bbda7282aaecd23f71a2ba759b28fb82c256d670bcb6354b90"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7869/magpie-cli-darwin-amd64"
      sha256 "24ada9d69d8a025f75e006b77411ec88ab4ca2bd4bd8cc90c412b09f09562e64"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7869/magpie-cli-linux-arm64"
      sha256 "bccb7530c8178fd264e9eca39e4393f142d8b3cfb5760a44ab709df9d0475781"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7869/magpie-cli-linux-amd64"
      sha256 "aed9e585cb549142e12d6f421c5bb2b6bcf08401940a00e8c22ff5dcbb2e3a47"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
