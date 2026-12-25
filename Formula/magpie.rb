class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7626/magpie-cli-darwin-arm64"
      sha256 "7af21da111b310c0b6bc94348a0863a08242388e51caf2bb75c7ab7d5c4f6c0b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7626/magpie-cli-darwin-amd64"
      sha256 "ed971d24df61a177b7bb3fd11afdcf643b8cc76ff030f586fccf4f1f58a0b5be"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7626/magpie-cli-linux-arm64"
      sha256 "e4a50b1ee62866f486515ea9363d1b27119e21bdf575a1a47762604b949cf694"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7626/magpie-cli-linux-amd64"
      sha256 "e350db398ca0c002794efe3b1f106d66092f09d5433b2f8f1f45bcb2ea5250bb"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
