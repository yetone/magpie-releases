class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6382/magpie-cli-darwin-arm64"
      sha256 "1c100bd4650d78eb1f57e5d4de85debb0b250eb55e73f881e3b43e4d78a7ab61"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6382/magpie-cli-darwin-amd64"
      sha256 "e60054507b7590a7690acf7136461ef0854bbedcfe5e29e4db71f5a315654859"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6382/magpie-cli-linux-arm64"
      sha256 "ddcb2dd9d66effa88149a831f099c448031fe621310a84885924961ed262b6bb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6382/magpie-cli-linux-amd64"
      sha256 "c156288b69b29d00637412a3a4ec77a6cb80aa367d88e8e0e94d7ddbc6e1e20c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
