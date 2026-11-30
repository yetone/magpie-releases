class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5215/magpie-cli-darwin-arm64"
      sha256 "58b6095771473be823c498a82c99422120586f4fe608781b942434f81cd6755d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5215/magpie-cli-darwin-amd64"
      sha256 "ff0dc3a0658ec4ff4406cbf2786c13e4acc44f29af6b7cc3b5d42a8d661006e3"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5215/magpie-cli-linux-arm64"
      sha256 "7ca1f900c89a331bd0e779b4144eaf210d18326ba7767eefedc927d2301a3c1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5215/magpie-cli-linux-amd64"
      sha256 "6cc6ca327ce3689a2eea40e7524a10221af1fbd21ccced96913bd3b2248e4d23"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
