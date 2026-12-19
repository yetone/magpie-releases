class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6828/magpie-cli-darwin-arm64"
      sha256 "f986b1fdaedb3f7a25dc96146a92e82e7ed08e81254a3d5a7aea9794a6f6b2a0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6828/magpie-cli-darwin-amd64"
      sha256 "73b09c591318bd98d06220d4eb64acd046ccdadfd96515b227c2c7ee979962d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6828/magpie-cli-linux-arm64"
      sha256 "3c617e13b729fb771266b6f1667e903c4f28c00078dee9804aa078dd20287b52"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6828/magpie-cli-linux-amd64"
      sha256 "53b35e4982517818b406ce826793cf28d2b5697918bcbd3e1b83777f4d1a2661"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
