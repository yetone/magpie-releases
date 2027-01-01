class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8211/magpie-cli-darwin-arm64"
      sha256 "2635b30ae3100137ecf490e6e314fb2d46ef2db37855dd43262ad42c182de33e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8211/magpie-cli-darwin-amd64"
      sha256 "26cc5860919ce1d1ddfae98265c58832b6aaf6e948cfa844462689e9f2c08291"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8211/magpie-cli-linux-arm64"
      sha256 "e690bb02e5f827d68c974b5c9baf5966fe877401ded2807986e328365c4a945a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8211/magpie-cli-linux-amd64"
      sha256 "169b7f17dc7c7aa9ff0315d8e39782d780a335f681a0707331964fa7b2e0b959"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
