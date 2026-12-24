class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7412/magpie-cli-darwin-arm64"
      sha256 "8c374256f48216d02cf51c3e8194ad97a9169e6a8b88c354affe7fada269c67f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7412/magpie-cli-darwin-amd64"
      sha256 "e4a694ca63ed5ed4e8c834f21f45080c17286f424218f8f390789241ef6ddf0b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7412/magpie-cli-linux-arm64"
      sha256 "f0a77c2695ac71c15d0e45a6fa2f9178bb683dabd60929c4bb380bd05866e662"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7412/magpie-cli-linux-amd64"
      sha256 "af1b4cc11c1a6688b41de599fc829593ffea3fe58137889087d11c52fc9fc8cf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
