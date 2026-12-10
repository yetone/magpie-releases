class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6127/magpie-cli-darwin-arm64"
      sha256 "76444ee9e785d5ada435f84ba66b4a017b8f2e288e8c8ea368354b11549d0a3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6127/magpie-cli-darwin-amd64"
      sha256 "4af1955084f057dac526c8202acac5406b7925be8f7c569ce88180bcad2cb905"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6127/magpie-cli-linux-arm64"
      sha256 "999a0d4c6b9e35b61ca1e8d58f0925ff28242663fdc5670ecd11f9999b1e96bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6127/magpie-cli-linux-amd64"
      sha256 "f0c3b9086314becfb7cba1ea400dcd3504839af74ac91cbcc32aad0786dc049a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
