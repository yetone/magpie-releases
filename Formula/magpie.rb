class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6205/magpie-cli-darwin-arm64"
      sha256 "faec8feb85903583d1bf45287263f4daf16cf6a83392f4787659c3750ea80a1e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6205/magpie-cli-darwin-amd64"
      sha256 "8d78e61d19add93c940dab788187cb50087d89ceefb1925af3933a1c4c71a3ad"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6205/magpie-cli-linux-arm64"
      sha256 "7544def839a291a39b6ef31c840017129f1ac79697c04bb5c220bef8294988cd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6205/magpie-cli-linux-amd64"
      sha256 "bcd80c51abdd5f6ae9777aa44186a8060176dec90e54aaefe943be0c69963f7c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
