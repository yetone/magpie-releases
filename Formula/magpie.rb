class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7667/magpie-cli-darwin-arm64"
      sha256 "7fdabfd2a7cf22e352534a38c323c6f5dd7635296a23929510bc432b1626df19"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7667/magpie-cli-darwin-amd64"
      sha256 "e8fff2d74b3f7364d9037c96d9653cfa561a6f7507269328f8d380c47fb999ed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7667/magpie-cli-linux-arm64"
      sha256 "70912a9c6aa519f501e4b55eda2dc21746d878ded1e6d56c54204ebf63d4a875"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7667/magpie-cli-linux-amd64"
      sha256 "df31b5ae749dc40a1a448f4a573a5fec27f9eef6a2d8b2628826facf7e5c7eb9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
