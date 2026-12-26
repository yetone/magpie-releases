class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7724/magpie-cli-darwin-arm64"
      sha256 "167669cd17b76568a0ec9e201c0f165c2a9351c4bb01633b0ed80d6c538f2d7d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7724/magpie-cli-darwin-amd64"
      sha256 "92e60d86165a5344f6b07e2257bbf07f7380a1f3d7229ba219f7817156be26af"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7724/magpie-cli-linux-arm64"
      sha256 "c6c0a4301d49af19cdef83de4aedcd5ceecaacdeec8740983fd0eef245d605fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7724/magpie-cli-linux-amd64"
      sha256 "18e9722c80686b7e212853b3bf855afd736a8dbcc4b82f180fcdc1ecbb6475a2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
