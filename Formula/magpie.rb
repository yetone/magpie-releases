class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6751/magpie-cli-darwin-arm64"
      sha256 "c24aac8e5fc573395f1428f74ec0993662ff28a7289a693fd770e4c1b9185874"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6751/magpie-cli-darwin-amd64"
      sha256 "65d913b32a8f4030049720b05704dd51b4a847bd3c4a6e79d0308d1f984c7fe9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6751/magpie-cli-linux-arm64"
      sha256 "dc3c064535fd2c6388435c2f0f04bbdb6404bf0d3bb81820179bb4d29d5e5d1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6751/magpie-cli-linux-amd64"
      sha256 "61590d9de1ddc90e158101e4706e176d9cc612561175515fd5da626a65080eef"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
