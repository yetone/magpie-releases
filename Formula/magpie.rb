class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7445/magpie-cli-darwin-arm64"
      sha256 "10cdd1939f4fa59620858dcbaa1275e5a130db2a7be4fc6fe8d4d73ca1fae5ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7445/magpie-cli-darwin-amd64"
      sha256 "d69ebfae6b1bf964512b985cae7b855ea7ac38d5e0d9b3098bfdbf214c032dc1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7445/magpie-cli-linux-arm64"
      sha256 "1d03572a75385b21d5acc64bdfcda3c45af31019a5d94bccdeb1d7f046390ace"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7445/magpie-cli-linux-amd64"
      sha256 "9d33ca5a20f4d4757634be88aa136c5604f95d9973fcbcf5f8e8547dc24354ca"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
