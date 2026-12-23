class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7189/magpie-cli-darwin-arm64"
      sha256 "302caa8a1b21ac1fe06d0d2f010fb905190259216e93c277ccb1d805727c7564"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7189/magpie-cli-darwin-amd64"
      sha256 "ae2c69fd284aae1cb5df776b14f0b16beb4044a870470fb604947274047faf65"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7189/magpie-cli-linux-arm64"
      sha256 "b246a7341f5e2bd0b19b0d178e6c61e64248ab8cfc667d9a690661a5fb80343a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7189/magpie-cli-linux-amd64"
      sha256 "f6054fecf20e6a4088847e8839cb53863086664c468068cf8f045d8bff9f1432"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
