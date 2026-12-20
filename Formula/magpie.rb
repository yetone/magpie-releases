class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6900/magpie-cli-darwin-arm64"
      sha256 "0a74432946228a3869e9ab2f7a57a390814d2136520edc3efe62ddd15f917335"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6900/magpie-cli-darwin-amd64"
      sha256 "e73575c810c5e5248a7207f43988aaf4d13ba5ccce88f277879d60d2c45d8f29"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6900/magpie-cli-linux-arm64"
      sha256 "756778bbe44a4c4c8b3d2f60bb14437aa9941281fafc9212a3a7d558545270ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6900/magpie-cli-linux-amd64"
      sha256 "c28a75bdc15b6cc7497f20c552ecb153aa2c745bf54ed76d5ba421d6861f2a67"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
