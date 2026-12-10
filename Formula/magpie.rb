class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6146/magpie-cli-darwin-arm64"
      sha256 "995f58af5748da9fbf9fdb55f2a298d136cea341b107738cd41b0d48849f5fca"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6146/magpie-cli-darwin-amd64"
      sha256 "e75cab88144b0cbe9cd462e00cf9c13d58ffc99ce73dac81084e275117898615"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6146/magpie-cli-linux-arm64"
      sha256 "0be34fae17ff03a7d6727363cd9d0ad8978273dcd35bfae5ed3c5c9339df63ba"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6146/magpie-cli-linux-amd64"
      sha256 "64eda86d69933116676982e1111ff22f47a8648f7588ac263766858ceb8935a1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
