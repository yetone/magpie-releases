class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7038/magpie-cli-darwin-arm64"
      sha256 "015ddb1fbe5da8f06b56ccb8847a11ba00fb2da5691fdfd90cf32d23bcbdc5f9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7038/magpie-cli-darwin-amd64"
      sha256 "9a762df3008ccbe2994e7f512550e5024a94611f2fc269134bf0e991e3226b52"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7038/magpie-cli-linux-arm64"
      sha256 "e26b71200763681980e5a83a48625f90ed99e53fbb047554727ca3053ca9a46a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7038/magpie-cli-linux-amd64"
      sha256 "313f3ec718101c2ddfc9bafa5eb1172eb2697b53452f4fe6488f7c7b7e207926"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
