class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6129/magpie-cli-darwin-arm64"
      sha256 "f5bc0cb97dd0076b65cc1746d224a41c42a6fd42abc3f7a89307eeb10ea73e62"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6129/magpie-cli-darwin-amd64"
      sha256 "ad5a9dbec2f505c60e77b3a28f8eacb580e49bf3839ff3fa23b1afe4021701c7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6129/magpie-cli-linux-arm64"
      sha256 "8cd0e096eab08a4b5c3b11f22dc1c5f353f2e00d64e418e33cb675a17d112128"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6129/magpie-cli-linux-amd64"
      sha256 "437c6c7255ce266b1063950b62708076e020a63eaa302b366255a5344e8e48d9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
