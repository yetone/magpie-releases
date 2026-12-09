class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6030/magpie-cli-darwin-arm64"
      sha256 "4b2748817db2ef80951268051ec78738a91e8db0791ced89c9f31b67502e91ed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6030/magpie-cli-darwin-amd64"
      sha256 "6169ce7df104a74b3b00a1d3084a42cacc1b9e03cfd675b17e417f85c800cc25"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6030/magpie-cli-linux-arm64"
      sha256 "755e898db1eca932b1c8bc808d350749e8e8b51280ae42af8004e2b0318cee0c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6030/magpie-cli-linux-amd64"
      sha256 "53615bbc40ba27332e8c543c9bc1cc96f9f609fe81ee8b9204087bdc4923187e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
