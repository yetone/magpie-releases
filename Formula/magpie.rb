class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6413/magpie-cli-darwin-arm64"
      sha256 "048f18e76ad042a682e431ce171987c52fa266c20d35952ff85be3219da0f434"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6413/magpie-cli-darwin-amd64"
      sha256 "a51adf7503c12066d3fd2f666b21315177b32a1ad9db59ddda0082def59867fe"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6413/magpie-cli-linux-arm64"
      sha256 "b9b526f6b4fdc7d08b2a55f4f76477f123a87678dd8d2edb712ddc1d81734179"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6413/magpie-cli-linux-amd64"
      sha256 "9cb701d458386c47172282a60a26a634751d74b6978c1c79380ae9bb2141f455"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
