class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8256/magpie-cli-darwin-arm64"
      sha256 "361782fda563bb879b546ec4d00c1432c35d8687ee610dd61251ba8b32bcb2d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8256/magpie-cli-darwin-amd64"
      sha256 "ef64ca2c80668e8b3d4611918af2f8be20ddea88c99e96f1b5b09e9e7f1345b4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8256/magpie-cli-linux-arm64"
      sha256 "72ae76c9137a633d46cc2e6bc1dc72e27242cb6663364bb78d97cd0896e8f601"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8256/magpie-cli-linux-amd64"
      sha256 "d16a9cc598e3b42611a51c8defeec7b3c6d854fcccd102ea48912a791e95c8a9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
