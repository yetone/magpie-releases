class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7404/magpie-cli-darwin-arm64"
      sha256 "ff890fc8ee74f20a0b6e3e44afda2bc524c20764b3df063e73e8a409878ef270"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7404/magpie-cli-darwin-amd64"
      sha256 "e4d70b33f17fec0a42b27745ad31bc55c4917faf8ec680b046aceabf1f6da70f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7404/magpie-cli-linux-arm64"
      sha256 "64b6ef724943aa83e781edaaa61cd6847dfccdbbd2458f3a32510cb0217fd996"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7404/magpie-cli-linux-amd64"
      sha256 "008d005336c4bf869fb3992df47e091c0fb2334c9e99dc544ce6e18d5087336e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
