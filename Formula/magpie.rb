class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6962/magpie-cli-darwin-arm64"
      sha256 "4fef6a07a40d51e54106a82d1c03fb9502320f51fad224347d54059d67a3fddc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6962/magpie-cli-darwin-amd64"
      sha256 "2bf0e77ebe2411edfbe0cedcc053401ad4fe527f845b487e4b30d09b290765f7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6962/magpie-cli-linux-arm64"
      sha256 "64b92b78561bf24df03e753e82f2e8a235dbc3a2f40a3b0f56fb1d81ee033a70"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6962/magpie-cli-linux-amd64"
      sha256 "43b58f7e7768c9c7e2502ac7f08776025276726b8ee3e2d4aa3b6e741cba5006"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
