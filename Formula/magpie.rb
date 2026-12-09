class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5989/magpie-cli-darwin-arm64"
      sha256 "362092af5cf7b1702ff263208835f4c5da211c326a8fc862a9927a1a2d4fccfd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5989/magpie-cli-darwin-amd64"
      sha256 "bad2534e92b331e92246b020c7b4043a629ead4135b6e868bfc079d4a8df3cbc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5989/magpie-cli-linux-arm64"
      sha256 "43c975faebf1da20b290e4ea4554c4f7638de8a0a8900c6ecce3b5152d5317b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5989/magpie-cli-linux-amd64"
      sha256 "085d44f71a3efb62c01546ba42ef43eaaeb4e5c7374796c72b3ca93bd3c4362a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
