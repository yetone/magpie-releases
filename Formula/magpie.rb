class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7173/magpie-cli-darwin-arm64"
      sha256 "ff81d1f66f3f8face879b894639f469e258e47150c4ddce3c324996cb7f2efee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7173/magpie-cli-darwin-amd64"
      sha256 "a06f8c4958746d2027e015b524a9dab51cfbc6b18bfe7f27b9f66b51aa17732f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7173/magpie-cli-linux-arm64"
      sha256 "59bc6ba25b6fc84685d2bb06cc4e572c764a32ca72c0d05192fb38d07731c59e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7173/magpie-cli-linux-amd64"
      sha256 "27aa593e0483059dfd8f86d6c7b149111b0b71d2648b907e2209e0be89cd338f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
