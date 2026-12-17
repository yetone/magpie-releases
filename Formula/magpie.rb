class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6643/magpie-cli-darwin-arm64"
      sha256 "e6793c0dfa99c865f7516a48090e416fff48c60150df61160cbf3432f167a8eb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6643/magpie-cli-darwin-amd64"
      sha256 "4aa5bcaacb0b11df1de44211cf65eb6558b0ac77a6747747c179531901808e29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6643/magpie-cli-linux-arm64"
      sha256 "671c6f731082de336424b55b953b8e975e817e778cbf8d34ef45ca6b420070d5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6643/magpie-cli-linux-amd64"
      sha256 "0280c8aafbbd9a76e8aea48438a92d2636c667be5f80a7efaf6c8af02be8b27d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
