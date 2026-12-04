class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5619/magpie-cli-darwin-arm64"
      sha256 "6afffae8409e3bf0395e92bccdf1026bd89da399e6643a40beb589ea442f004e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5619/magpie-cli-darwin-amd64"
      sha256 "fb8247c7c24ccc03023f669470949831a5725de901226ae8098592e3443f7a88"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5619/magpie-cli-linux-arm64"
      sha256 "1b445c53e703a72b6810bbc06544c64d40e29e46b4f16c900d94858842943c11"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5619/magpie-cli-linux-amd64"
      sha256 "7c86bb5b49a257ca44f5d5d126eb414aafd998585cdeed25a77e8f8b7f2a0104"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
