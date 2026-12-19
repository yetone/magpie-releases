class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6823/magpie-cli-darwin-arm64"
      sha256 "e1664fab599775c7a72b959923b9bb06071c8090b61b01b2e89ff4714552760b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6823/magpie-cli-darwin-amd64"
      sha256 "f8c7aa8640b6beafb0029589a4a9728c47c5492ccd42a22424661e1c050d1f26"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6823/magpie-cli-linux-arm64"
      sha256 "1e47e82c7249141edef16d6afe8edee1469a0d988436679166be1711ca8e0da7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6823/magpie-cli-linux-amd64"
      sha256 "9c9c80a0e185cbb1376b8f9006d7d2b1960f247b270a910e4f541445f0950b16"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
