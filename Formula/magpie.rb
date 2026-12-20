class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6907/magpie-cli-darwin-arm64"
      sha256 "28fe472e0d6514a71a207d08dd729a3b9f43359112530bd0173b9d3b2caf120b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6907/magpie-cli-darwin-amd64"
      sha256 "7172b1bd92cd129bcc4b0811284741772b6c2e40912931ff30b71b95ee7dc8dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6907/magpie-cli-linux-arm64"
      sha256 "7f14880c89dcb2d13733c9587b4c096e2000196127a51457208354daadbb1db4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6907/magpie-cli-linux-amd64"
      sha256 "b7b4b852fa53c3344374b1713f85df70741e47b03727cd3dffd0e5d9b8d2fdc1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
