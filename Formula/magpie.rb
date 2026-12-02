class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5411/magpie-cli-darwin-arm64"
      sha256 "b2f13540a065103df7899d40583957d0080e8c9dfb997b40b66a92559134585c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5411/magpie-cli-darwin-amd64"
      sha256 "995820708052801ae07447485a5c96f51fd9a4f0a76d3ebe1f8f2f4656cf162e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5411/magpie-cli-linux-arm64"
      sha256 "ad54b45153f2fdfb369a1bf73126df1057101b94a598c8a80504ab1308ee28df"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5411/magpie-cli-linux-amd64"
      sha256 "4526c31bfdc199c6c28ec921f53320fd2bf3e497b3d709eceb05e63d23e38849"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
