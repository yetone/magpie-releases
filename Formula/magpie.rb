class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7269/magpie-cli-darwin-arm64"
      sha256 "567c79cbaf4698b73fb9fca4636b90b2a426cf294012973d97c32c80825517a5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7269/magpie-cli-darwin-amd64"
      sha256 "f6e8ea67857bf448f5f108ec098207d8b8ef5c9e9886bed8b0acdca143679750"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7269/magpie-cli-linux-arm64"
      sha256 "7a14b2c8efa03f1f053fe11eaebe30375fe21aa3a202209b4a489da186a4fce6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7269/magpie-cli-linux-amd64"
      sha256 "28f731a81ff332589711b8d9a5b35af1565587c922b91efa6c5f12aedd38513f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
