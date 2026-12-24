class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7472/magpie-cli-darwin-arm64"
      sha256 "2e6afb3cdedc7738649d7712579edc47751e17d674435ebdaa4fea685a5b4705"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7472/magpie-cli-darwin-amd64"
      sha256 "4d703f551fe95cb71d7c40fb1716e88a3a68f891ac98d40fbb7e25710adf246f"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7472/magpie-cli-linux-arm64"
      sha256 "28364bb700edfcff94adde419ecc240e855ab21066c8e41a5d1ec9b307918d7d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7472/magpie-cli-linux-amd64"
      sha256 "f626c5d48d9d957c2f2d5280e34d98a35b5dca404a6d4ec2a7abe2d271995bae"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
