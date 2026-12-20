class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6917/magpie-cli-darwin-arm64"
      sha256 "bc64aafbb58b6d21e0d25d60db51b38f8ae33dd9baeb4b2a326ae19e14d874be"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6917/magpie-cli-darwin-amd64"
      sha256 "35d5a2231d87a59d767e8ce7b7f948ead610b8ecd2801b8ed680740a9a0be4dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6917/magpie-cli-linux-arm64"
      sha256 "1949cb82cc258a33ab40d33f7de3069a794199651f92a3a47cea2838cddda796"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6917/magpie-cli-linux-amd64"
      sha256 "9231129be2449c0a2579ceeb1d31fb9766d83ab52d8798f55fb29ccc1fee2d50"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
