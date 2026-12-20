class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6983/magpie-cli-darwin-arm64"
      sha256 "e0bf7e7901c83e4e1754b2e4077cac322348a0c8d8ee6a3389ad8ea24ffa4af5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6983/magpie-cli-darwin-amd64"
      sha256 "bbf2ba144d7b91ea91de7492d1f9f76d5d7c1437d37d7d43eb07119d216226e0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6983/magpie-cli-linux-arm64"
      sha256 "23d5979f475e89a0d3bbcf57b37f20fa0de1eca5369e1014163fe30fb7308e45"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6983/magpie-cli-linux-amd64"
      sha256 "03c6e1b24fe22d8c1d5b3d422766078c196063b79b521bc826eefd4b682010d9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
