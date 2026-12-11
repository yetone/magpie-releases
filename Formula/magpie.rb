class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6167/magpie-cli-darwin-arm64"
      sha256 "73883fb2b0c7de222d5de2b96de6287102ce0a003fad6cf0726a343dd120a489"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6167/magpie-cli-darwin-amd64"
      sha256 "a0bcdceb7cf373cf9219cceb9102045580514011ec87897977d94f61052edfc6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6167/magpie-cli-linux-arm64"
      sha256 "38acfc5516ad55b14247523836261fd5f3a8701ee52f4264299f33d72959530a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6167/magpie-cli-linux-amd64"
      sha256 "3ba1da21ed19b58de94a9f0a9266e3d3fdabd312765026d08b3980513c6976bc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
