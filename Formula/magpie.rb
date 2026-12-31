class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8106/magpie-cli-darwin-arm64"
      sha256 "736d71ec2850ec8cf2a4272fa38a21b5e62fbbdbfb5c0540382d036adc165c8d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8106/magpie-cli-darwin-amd64"
      sha256 "e91af61493699177e91c3808910cace0c0b651485625370c634fa55a45b7b974"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8106/magpie-cli-linux-arm64"
      sha256 "992ef0afb5877ecf232b2ef84a1bfb9f40bd713ab343a46d06bfeba8a1380e55"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8106/magpie-cli-linux-amd64"
      sha256 "21ed442c4253695e0d7915ddabcd69fd44da1fb433755eb6e3b86d5a0d6ba85a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
