class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6249/magpie-cli-darwin-arm64"
      sha256 "7d91bcdcade89ab8f3ac8918f183e805365f6f842c4f47a92cde1c44fc9aef65"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6249/magpie-cli-darwin-amd64"
      sha256 "848c3cc435fc0f0018ce57cf6ee7ccde0756b1bd8b05b5e0e404deee6821166b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6249/magpie-cli-linux-arm64"
      sha256 "64a816391bd13eb495ec12b302e1f846246337297de68ab448c90caf775ea09f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6249/magpie-cli-linux-amd64"
      sha256 "f92aced25a7b6a8f02d70bdca9a8059afd05f71261b3417faf392650886606dc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
