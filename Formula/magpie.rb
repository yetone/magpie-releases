class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8270/magpie-cli-darwin-arm64"
      sha256 "64402ee873fa55f328338229b118b6234a5de19121102da68f46bd123ef84a5b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8270/magpie-cli-darwin-amd64"
      sha256 "d410366072b5553d0c2f4e6f44f323ef69ac8426533fabacf7db01960a5b0130"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8270/magpie-cli-linux-arm64"
      sha256 "aa685d700f20942a437f083cd26088cb930a6b6b907c8a5948d81b091f5081c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8270/magpie-cli-linux-amd64"
      sha256 "955c61a0d0d46304f802fbc0d99b556b37521101bd050894dd2a1dd2275f74ac"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
