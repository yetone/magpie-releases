class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8021/magpie-cli-darwin-arm64"
      sha256 "0cf55412646740bedbc5ef206824a4b6e96dd249eb32e05ca866c74477f5976f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8021/magpie-cli-darwin-amd64"
      sha256 "750d02b918b7e4a76a31ba63d2e0a921a71278eaac2b5903f41d26d665e95107"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8021/magpie-cli-linux-arm64"
      sha256 "8dda909e09755ca5662bdc1f2eb1786618f9a31e9a58c6f5757ba942b6cb412a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8021/magpie-cli-linux-amd64"
      sha256 "83e2efef6ce42b95ac02d89f21cb84cd2ab83102e5c7064080f4fa26d25bbe37"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
