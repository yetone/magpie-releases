class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6280/magpie-cli-darwin-arm64"
      sha256 "5b2d76fe921993cd3252f668d58106a7e1631b3b424bbbff2cf593f0cea2edd9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6280/magpie-cli-darwin-amd64"
      sha256 "6fb8cff6847656323adfe8dc85f3e6c135f2bf67b347bfbaeabf295f29a7c63d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6280/magpie-cli-linux-arm64"
      sha256 "e3963a213a3f224eeb090db4aa4b5af5afd123132af81674b2af587919406df4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6280/magpie-cli-linux-amd64"
      sha256 "046f22c497d7145452d7b5513fa8b5b15c5034ec6eba4324eb46afa94210979a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
