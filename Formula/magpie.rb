class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6288/magpie-cli-darwin-arm64"
      sha256 "54055a5a73e1e1ec4527e067a67a27bdc1eeb4c7469d2cd48dd1034f37f4d938"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6288/magpie-cli-darwin-amd64"
      sha256 "691a635cb46f34b04c09499d8ab2ca64f775f970e1f607234c6ac9af53866661"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6288/magpie-cli-linux-arm64"
      sha256 "0f2c248de9aa4b3ba55806a078938671fdc6f6e2195c7d33624d8faea2f3ca4e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6288/magpie-cli-linux-amd64"
      sha256 "cdeb0b77ecd8c7a70a7ea504d9a64a86a5e097dd2c908341ae6ef5a18b1d894d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
