class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7105/magpie-cli-darwin-arm64"
      sha256 "14fa1dbbc1dc9c88cb5b3001d1efeb773a5dc5716037c9dbfa07320ad15086e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7105/magpie-cli-darwin-amd64"
      sha256 "04d9fc043db0771c26bd8990d592fc5c1e31bbee94680df362838e50e72a1b11"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7105/magpie-cli-linux-arm64"
      sha256 "6b4834dc51b6026c81fc87db02967db55101bdcce10c2e58e8a6b352f4a63141"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7105/magpie-cli-linux-amd64"
      sha256 "25f5b2c6971acb230245a5259cf6ffcd8e77008e3b57f13280c1f4c08ff191de"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
