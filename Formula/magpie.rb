class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6641/magpie-cli-darwin-arm64"
      sha256 "6fedd3094be5cc7d240adcc318e3627d1d37ba7c71323fd7228dcd06b24ce56d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6641/magpie-cli-darwin-amd64"
      sha256 "80234678e8c22d68eb835674eb1ea2790aed0c41c882772e5df4885214c9f8d8"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6641/magpie-cli-linux-arm64"
      sha256 "4677810a0c6a0d43272962cffe67317999774190d03473705d88efd34b309aee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6641/magpie-cli-linux-amd64"
      sha256 "59524fc72021004dc148ec62d4c7ec8f13e0168fe0c9ac60c8a0e27eff02b28a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
