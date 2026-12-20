class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6976/magpie-cli-darwin-arm64"
      sha256 "8e57dabfb20e58c0322b9bfa846d1648f799a2fe382297640b25cf374a534843"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6976/magpie-cli-darwin-amd64"
      sha256 "55cd40da5e2dd71114133b5aab07d1083ae3c20f211c65b32d004a2ecfbc6b49"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6976/magpie-cli-linux-arm64"
      sha256 "545ac06ece40c22bb00b040779a24d5b6d588a64f21e19c4373c47fc0fe1e52d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6976/magpie-cli-linux-amd64"
      sha256 "3734dbe8a8434131badafe6e2bdc6a447579824b16dc8a5a5d13dd7fbcc3aa03"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
