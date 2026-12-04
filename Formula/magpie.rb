class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5668/magpie-cli-darwin-arm64"
      sha256 "b8a92e54f1a5db7dad80276a50dc6659bb7123057cf034123793e8dd679ad661"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5668/magpie-cli-darwin-amd64"
      sha256 "7c45815da0e4d797cf69a819ed4b940fd4c0dcaa3acab79ba76ef2d13b566f5b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5668/magpie-cli-linux-arm64"
      sha256 "3ae0af06ccf55cf819690d2e5bc5801564d8132b55a6a333b6a689271e517d89"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5668/magpie-cli-linux-amd64"
      sha256 "9f3294b6bee9b2fb64eef2cfd191f560302100fed3ad89c0d4c5bb587c95805f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
