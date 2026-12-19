class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6810/magpie-cli-darwin-arm64"
      sha256 "16f7612379e8bc5c21d1a2b75c581a0b1ce885f1e716905d8c570a13b7d1efe8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6810/magpie-cli-darwin-amd64"
      sha256 "65dfb127a2fff555814316525fdc8e8882dc56287a9a7cb8b358cf369eb96628"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6810/magpie-cli-linux-arm64"
      sha256 "9f0652224f6cd2f7fcead06bb82cf00361c62217b353cb3f37c2984e49f0ba96"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6810/magpie-cli-linux-amd64"
      sha256 "123940550660446242edb2c32e8fc3de4ae8406c1d80eb7ad6339a97765ede41"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
