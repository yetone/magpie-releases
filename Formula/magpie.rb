class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5537/magpie-cli-darwin-arm64"
      sha256 "754bfa3a2ea5542366faa6ef93b469ad938b6b119da01d1cce655b0c4a9e01a1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5537/magpie-cli-darwin-amd64"
      sha256 "b8499cc22fb933949af415319096e9bc216bbdd5c9f610f14c9f6640407b5f22"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5537/magpie-cli-linux-arm64"
      sha256 "3fd44270efd8af8b1646d7f2b8e8d241557cf6e6e45230620ebd48637503ee40"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5537/magpie-cli-linux-amd64"
      sha256 "46b33bd51289fdbb877a9305b02154636837876dbce4286989d06dc2bded8d56"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
