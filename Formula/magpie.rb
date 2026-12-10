class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6138/magpie-cli-darwin-arm64"
      sha256 "e9bc9c48d8a30948ad042a601c54ff1a8c4bc53261cde297028e8f68224b4f43"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6138/magpie-cli-darwin-amd64"
      sha256 "7165b1739dafe10ce03b244b96d8d68b0fbfdac0cb37be5bdfe9ec3b1f48b7d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6138/magpie-cli-linux-arm64"
      sha256 "d1dee92894f40ad3969d2947a3f5543f1f0f4035608bd04dc43023c28c03dc3f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6138/magpie-cli-linux-amd64"
      sha256 "5a8bcf93800e2f500f3cbe7a097333c2709609563c41ab8d201156a1a043bf55"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
