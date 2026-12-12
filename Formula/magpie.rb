class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6285/magpie-cli-darwin-arm64"
      sha256 "2dd9904df69b6e8be884f79d5cae93782fbcf1332f2f492888a6ae7d1d31a591"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6285/magpie-cli-darwin-amd64"
      sha256 "e3758101ae0ad9b294824f28ac3084eae6b3ebb16b5ff3103b83a8d3a13c44c5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6285/magpie-cli-linux-arm64"
      sha256 "6582d65a912365c461e347b894978d2596f6071515b18a5dd3cef9940a30e403"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6285/magpie-cli-linux-amd64"
      sha256 "4df13b61c91e8904d6deb31adcb341ef4b9d65c2a047ba9b7413a227f54ba180"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
