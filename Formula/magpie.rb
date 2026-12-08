class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5958/magpie-cli-darwin-arm64"
      sha256 "9ac52428e34e1568656634805743da122ffa7a3c04b3b1005d640aa8fd0b80c8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5958/magpie-cli-darwin-amd64"
      sha256 "503bb0eb9812c59691159f997dcf1d2e84184b23891210ac6675a317ca3cee66"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5958/magpie-cli-linux-arm64"
      sha256 "c899a4230a8ff328c1f67931ac00031d080f91b71e5b1dfa7a43eadb775b2d77"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5958/magpie-cli-linux-amd64"
      sha256 "b88594070fff042e18c8ee90f3bc66ebf0ab42beb1ff08e38a89bf1440a8de31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
