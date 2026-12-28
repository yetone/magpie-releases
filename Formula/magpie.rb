class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7907/magpie-cli-darwin-arm64"
      sha256 "7e2caebac1d57ae566c1862c0fbfe323dc746830213015c34c4d6a4f864e38fb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7907/magpie-cli-darwin-amd64"
      sha256 "bcf29b333c1910888b29f494cb0f795706fb908b7bdc2b87cec1cfbe6612999a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7907/magpie-cli-linux-arm64"
      sha256 "054d7dad0f41c8c9045071167c35451c283c2468a7cdf00bd07182bdff61ba99"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7907/magpie-cli-linux-amd64"
      sha256 "cf344c81e115a3a09a5e27d0fa847a74184840b01997220c93fe3ab574e21458"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
