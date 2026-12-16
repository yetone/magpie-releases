class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6630/magpie-cli-darwin-arm64"
      sha256 "cd1b0f8f50f845102448eeff73574a3450a77e07b0860959404b18baa458acd7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6630/magpie-cli-darwin-amd64"
      sha256 "2c83a77ff1c52b67eea04cf7b7f7ffcc81013dcc5178ed046517c33ca3ffb7fb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6630/magpie-cli-linux-arm64"
      sha256 "0b7ee5f134f7ed54c25061d3a5ec996288c4fa00cb87461a3c1c73bb54f9be8f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6630/magpie-cli-linux-amd64"
      sha256 "5852af8bd987372cdf50ea1206be5cdad27cb81b01b39cf276cd40c1490cf2e5"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
