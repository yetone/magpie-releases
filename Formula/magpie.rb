class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7179/magpie-cli-darwin-arm64"
      sha256 "893e05b9523099870e6516a7befffd5f864726e4e5e9496a053de46acc477c0f"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7179/magpie-cli-darwin-amd64"
      sha256 "a9b7e25dc8f61e9894379a5c1870f8c8c429770ac48c283b35179221381c6818"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7179/magpie-cli-linux-arm64"
      sha256 "a984339fd8c7a320bda940325e07f56d3c6d260b9bc2ceceb0457f49579e7235"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7179/magpie-cli-linux-amd64"
      sha256 "25eb8842e92603352ce3b96935d2e9f963409d3ea5e31d200df006b3c325df18"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
