class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7745/magpie-cli-darwin-arm64"
      sha256 "d3d5dc3ded4a776eb51aab9ac282d2e64a2c23e1b8d6b0f2f9a973c5a1e78d32"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7745/magpie-cli-darwin-amd64"
      sha256 "fed83d22c139d6469cbfb14d28b87be1aebb8dbf63ce1926f53d62ca95cf3f4c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7745/magpie-cli-linux-arm64"
      sha256 "4eb4c078d05831dc3b27835010afc7d8246b7df15bc1005a6016cd485775f3f5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7745/magpie-cli-linux-amd64"
      sha256 "35b15f17a91bf5c28a715e13d3fb10d0ea4a1dc6b8fae2af77268f5da7b14a90"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
