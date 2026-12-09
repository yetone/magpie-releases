class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5993/magpie-cli-darwin-arm64"
      sha256 "08ee431aee612dae3ad2d90c28abde39f67ea7b96ae18703928bad699e9cdc7b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5993/magpie-cli-darwin-amd64"
      sha256 "8684dddec27b440f0e822f617edde72d0cd7b96aee9e91b701c3d8d39ed4ea95"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5993/magpie-cli-linux-arm64"
      sha256 "99bc4b9f65238b2b1ce6606b668530d3e2dd0b2c196c799583fb21c627709d73"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5993/magpie-cli-linux-amd64"
      sha256 "4a6c78a3a96a7f7b2074a6ed40687bd43d56e93849f346a847e0b91244a820d3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
