class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5845/magpie-cli-darwin-arm64"
      sha256 "36e63269b718086de17458bb34cc4dcceec616e036f45ead38ae51492b82279a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5845/magpie-cli-darwin-amd64"
      sha256 "b89b401f029e743318ce055ce291dca463784b39fcd814fef37c4ba5a205adfe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5845/magpie-cli-linux-arm64"
      sha256 "39d02cfcb5d187243e7fc545e8a1c9a427b2fd2e335fb7f610119fa6c32134fa"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5845/magpie-cli-linux-amd64"
      sha256 "2472bd5c1563cafa4809d0c8c2d18e2504248da665fdb71631ae05a4c27c113d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
