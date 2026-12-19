class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6813/magpie-cli-darwin-arm64"
      sha256 "9792d0bca2e5039946d3ad3707082c86761e02e634c3d34a3064b3662928a054"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6813/magpie-cli-darwin-amd64"
      sha256 "41a318785eae6ed1485fb22d17ce64b81a102dad62534da790b75ae9ae367b67"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6813/magpie-cli-linux-arm64"
      sha256 "3a50689c87b68a527018f557c11a8bb7fadc71489e2b362ee6fc0fab82ec362a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6813/magpie-cli-linux-amd64"
      sha256 "a96ca97a53594023293a386797a3cdc53de0a93e48c53036745efd2944c485ef"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
