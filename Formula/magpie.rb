class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7916/magpie-cli-darwin-arm64"
      sha256 "afff9d75284439c01c3d5ba12b369342c64a8dc9121ac7311b1bdaa0181ab58e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7916/magpie-cli-darwin-amd64"
      sha256 "c059483b6d5efba3e045195d78af487f5de3c10a2be7cde9e4035ed93cee956d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7916/magpie-cli-linux-arm64"
      sha256 "86ae1708044377436619e2e392cd8cdd8c3504ac4b44c75959610b8ce5c7ba01"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7916/magpie-cli-linux-amd64"
      sha256 "dbd99cbb42b8c0c29523d64d9a99c7ca4927a66091665262cefdc8338b9d6b27"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
