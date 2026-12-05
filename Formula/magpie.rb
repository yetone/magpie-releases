class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5737/magpie-cli-darwin-arm64"
      sha256 "9d57e28efd2e4956e4db673c1d8799929c8e918943ab249926aa16be18e29396"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5737/magpie-cli-darwin-amd64"
      sha256 "8ca332c0ee60b7d59c02f8344c02f5b0c58c5487b70af751543a30f9cea89514"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5737/magpie-cli-linux-arm64"
      sha256 "38d4e6d31ad3d9a9bca092528c85007b41e6376ff43c234fed674259e52c5e3a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5737/magpie-cli-linux-amd64"
      sha256 "dd7c8384a1f7418daa4a2959a15ccac691b8a2c33f2a553f2b5ebc42814de8f6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
