class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6839/magpie-cli-darwin-arm64"
      sha256 "bab06ea4b0d67f036a182ac844c945ff2b90f98f291bcde241353320c2c1000e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6839/magpie-cli-darwin-amd64"
      sha256 "5f154f6c5788aa49b8d9b6e5cf866c8e2ef06600d92a4f7a2d108f70597661e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6839/magpie-cli-linux-arm64"
      sha256 "caf5dd73d2ac355c706c908e9cac13312099d49e51c85d051ca12a28d3d1078c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6839/magpie-cli-linux-amd64"
      sha256 "8a586449d00247a9e3b349e76c07d935e5372f683bc0116d5e4db5f129f56237"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
