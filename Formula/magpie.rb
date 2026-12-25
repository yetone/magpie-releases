class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7619/magpie-cli-darwin-arm64"
      sha256 "aa3931ddd40941f75a00ce67e6320149d84e44f3efc016835242ce42ac8c780e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7619/magpie-cli-darwin-amd64"
      sha256 "3f51a165ee4a3e4e991e4bc71e2a883ed7881128a979a34e6fdf53f061970f13"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7619/magpie-cli-linux-arm64"
      sha256 "1f39c32f7ec98e95349e1311b1e6de310d6511c59d51b74669f67aa029394903"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7619/magpie-cli-linux-amd64"
      sha256 "2ad3d43343e3ec438a94cb8025064e023659ebfca0ab46035988c1649c8ffe55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
