class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7520/magpie-cli-darwin-arm64"
      sha256 "2e4911b51f4293973178996b5dcbdbf1c748baf0de7b897cca3ebb9f0f1cd06a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7520/magpie-cli-darwin-amd64"
      sha256 "d39ebd2db539b518118af27df80f827df83e1c61352ab7741896fd6d36a60234"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7520/magpie-cli-linux-arm64"
      sha256 "f53cfafd3b4f6ece6edd73f529a0b9cf532a631e1ab7bcfd9ba04aa446cb8a4e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7520/magpie-cli-linux-amd64"
      sha256 "33173e6dbb27ff03fca1f45809e07cc4d396843ff36d8fff20f9865fb80743b4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
