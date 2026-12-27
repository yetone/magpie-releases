class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7810/magpie-cli-darwin-arm64"
      sha256 "5793a866cf44dc126b5bc0b039514a462c189b415fed1d69b90288a8d06ed7fd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7810/magpie-cli-darwin-amd64"
      sha256 "9ee009cef1f3a556021bffb7f9778b070cf54ec1de0611e668dfe584420ab075"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7810/magpie-cli-linux-arm64"
      sha256 "203c79d30704971c4da03edfdb6b3cb0b840a0f71f313bbf8aaf16e22c4de0b5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7810/magpie-cli-linux-amd64"
      sha256 "7467f455e27f4bcee2c077cf92c56d95c5c35a3712a3e646b57317ddd162f40c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
