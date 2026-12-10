class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6119/magpie-cli-darwin-arm64"
      sha256 "f8de44e89076c9f8506d2f912585c80e378789909dc0d3f1a579644b9cbd4c6e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6119/magpie-cli-darwin-amd64"
      sha256 "2aa5e5bec3861465c99b3f36ac74c1d59d1e25447798b69c3401dc6c4f0401b0"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6119/magpie-cli-linux-arm64"
      sha256 "12ff3b93714a1c776f2529db9f402097d3baed858424b47929414718208ef0f7"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6119/magpie-cli-linux-amd64"
      sha256 "d216bc9b5449701faea700aff48e0ce4a0f7ae85ff851f61b2f4b90514612be8"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
