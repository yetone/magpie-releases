class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6687/magpie-cli-darwin-arm64"
      sha256 "c3dcf312ea4454ccd891445c6e802c0f4d75662832de37b3cd0c9ef2ce7aa23d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6687/magpie-cli-darwin-amd64"
      sha256 "c70a268de0cf46c78a5c51b119352cd2cd8d37ad62e9a58e60769bdc512c62f7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6687/magpie-cli-linux-arm64"
      sha256 "c51de90125b40cd8564ef0ec31bf7e87d1ee3c0cc8eae0b238a34ad6dfa76b49"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6687/magpie-cli-linux-amd64"
      sha256 "cf22750b1e048046f5b3ec76831c9bcbc569683e82e2c79476f78ac3050f1b52"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
