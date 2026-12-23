class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7148/magpie-cli-darwin-arm64"
      sha256 "623f7bae55084283a795ad42c0d72ad6e3f51c3e4dc2eddec54200914b3af007"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7148/magpie-cli-darwin-amd64"
      sha256 "2bc77ef472fe81edf587af89081ef66d8469a2e2f2cedeb2c033b25e0571236e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7148/magpie-cli-linux-arm64"
      sha256 "f79d3020874d70b77f1a1e423f1f2cbb60e19b85408ee0a96c5bdf184f51f8c3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7148/magpie-cli-linux-amd64"
      sha256 "3d525a5f2ce0732ab3f4c8fa493714400e381623ea6e434f34438a1202856407"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
