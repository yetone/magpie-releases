class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8165/magpie-cli-darwin-arm64"
      sha256 "f0d694b99a2dbb7c2182a53faa54b2a4fb970fc4a4b7e5c5148460e597aef707"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8165/magpie-cli-darwin-amd64"
      sha256 "f0ff906c3165c9255bbb8518367dbd885033869194f1882344b3a4e5cbe0a351"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8165/magpie-cli-linux-arm64"
      sha256 "134bcd66f4fc5a2dbbe9a12d20f8e2c3b8a8a212ee0a15a1a321de4ba768bcd2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8165/magpie-cli-linux-amd64"
      sha256 "f795564d709b90a568285dba760b492a1ca2d6cef639b642485664b6f5f595b7"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
