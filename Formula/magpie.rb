class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6658/magpie-cli-darwin-arm64"
      sha256 "1648f1b7291fcde73c4390d86d4f1ee46cb744093c6deb661bacc042e14a5915"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6658/magpie-cli-darwin-amd64"
      sha256 "d2ccfe9481699a9eacdb0bce82b4b93e5b7b47d01ed4a80e69892db64a171707"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6658/magpie-cli-linux-arm64"
      sha256 "669e3d125ecb504b19dbb1b0b88db3b96d47d9251d7a9834e969909f5ed859a8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6658/magpie-cli-linux-amd64"
      sha256 "6436210d7a5accb5068d4df803090657bd179666023f841e532153357974d38f"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
