class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7274/magpie-cli-darwin-arm64"
      sha256 "229e71f011ca64c6998a2f11cb9f2f1376ec3157d0379034ea092a1e3a9e617c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7274/magpie-cli-darwin-amd64"
      sha256 "238348a91dc189f6a51f8d8be152953451ad54c9b45a1e0af552b26ba20d1f5a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7274/magpie-cli-linux-arm64"
      sha256 "64df3313d3c08d14a725d5f68fe8ee073bad0ce6dd1e1f1dff127c0723bca0cc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7274/magpie-cli-linux-amd64"
      sha256 "d8c7baef2e3687f195595642913f0c0c64ef2d4067ef5cb01bb5ac75aa296f18"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
