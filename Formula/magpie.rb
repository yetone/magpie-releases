class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8115/magpie-cli-darwin-arm64"
      sha256 "43d579dfff9c13fa130a20fdb5d7cdcd09b9d7fda957da65a7f2d4f7b9eb66c2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8115/magpie-cli-darwin-amd64"
      sha256 "34420bbc8f11c3b589e8fd594fb9186d32e95169ac87e6dc75661bf32e8580b7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8115/magpie-cli-linux-arm64"
      sha256 "8bd0418b5bcbb45f20dd17c21819fb94b53e40061faab9078c21d07c6a948b68"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8115/magpie-cli-linux-amd64"
      sha256 "979ffb39f25b47806ab81adeea00e3895b2a0ea43ffd5febf56ea7322f356941"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
