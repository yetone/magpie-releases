class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7121/magpie-cli-darwin-arm64"
      sha256 "f2cfd48fb24a8d6e4fbf93bd32d9e58763b0dbb5f33a9e7bafe9f76b2e260ae3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7121/magpie-cli-darwin-amd64"
      sha256 "1c7a6f539c1ea1b1e0163b5f0ef1a1415f4e5001519bb098c05a3712cc6448dc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7121/magpie-cli-linux-arm64"
      sha256 "91d803529474e474a2c13aa4ebe865dd0345950dc6a368a896addd8c5feaa49b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7121/magpie-cli-linux-amd64"
      sha256 "86fd3f7ad42c815202ee3013818d5a1a25ea121aa1c4f182d9f1fac78529d7d6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
