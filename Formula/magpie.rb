class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6906/magpie-cli-darwin-arm64"
      sha256 "1c2cbbd8b4855bdfd249c2f882b4020693033ee75ea9531f2e9a4ad907498ea2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6906/magpie-cli-darwin-amd64"
      sha256 "edc22a9757e54d7ef77ce176fa8834752045c05bf5b7215ca9fb6e6058846185"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6906/magpie-cli-linux-arm64"
      sha256 "e9fdc604f26b7337ae2c8112a80e32a986752ff38a906e7f9ba9f920cab347e7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6906/magpie-cli-linux-amd64"
      sha256 "8908fbb75e705943a2e38980c2449d7f553731df9a40e4354cda0f632ca6516f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
