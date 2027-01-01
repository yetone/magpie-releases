class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8187/magpie-cli-darwin-arm64"
      sha256 "35e4153619c945c119d860fcadec264c7b029dd99307f59dc83a2dd7d2363dc5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8187/magpie-cli-darwin-amd64"
      sha256 "481543b29542b1aea3383da4505448c688bfc3bfd087cfd463909f4341b4390a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8187/magpie-cli-linux-arm64"
      sha256 "883a4a03703b132ae59901a1754eb4d345b3b42c894f01b067dba0963f39b04a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8187/magpie-cli-linux-amd64"
      sha256 "d613c4037ef145ca4156145d2fc8a0fa90de890f2ae389dab2bc987c005b837d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
