class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5471/magpie-cli-darwin-arm64"
      sha256 "423251c6c58f2a149893aa68c57b3213ee13553067351947cac892dbe23b0d5f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5471/magpie-cli-darwin-amd64"
      sha256 "dcebb197312be8f7cc239f95e4d1d7b8e3e35a55a2f9534d8f8c91440d2bb4df"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5471/magpie-cli-linux-arm64"
      sha256 "72ffa0d07496a1c816128a36265bf071c28bf0c73dfb974a95b893db28e3898b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5471/magpie-cli-linux-amd64"
      sha256 "6b63206582ccee4cfb0cc1f61aa1e248fef9a1085e6af77c755ea4779455cf2e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
