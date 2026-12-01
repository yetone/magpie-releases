class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5254/magpie-cli-darwin-arm64"
      sha256 "d5530628a94e149e38248b7025cb720ab3eb63014f586222937e2f65a211136f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5254/magpie-cli-darwin-amd64"
      sha256 "830b017a38acde0354b52e04f74d88c71a8931d72bbadb07f5a295184965b970"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5254/magpie-cli-linux-arm64"
      sha256 "925c79b8dacc28291717a426d6b3f8899c89a9979fb153e1e572c5c3ade111bf"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5254/magpie-cli-linux-amd64"
      sha256 "ef3808ad6376b2da568824198b561f549d87a700939c03c87b30f7a6b8fb877f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
