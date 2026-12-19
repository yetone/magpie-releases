class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6719/magpie-cli-darwin-arm64"
      sha256 "091614c8811a3d347e9017263d4799ae32c37fe252d882004ae6b139d4950bae"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6719/magpie-cli-darwin-amd64"
      sha256 "11dc1a2409f09b383d4837627adb5a3263fe5873675d6ab54e207f70513febdf"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6719/magpie-cli-linux-arm64"
      sha256 "e60bbe9ee49a05ce28167946aacfe2c7ceca9f8d8fa158b16c5c160aaf09306b"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6719/magpie-cli-linux-amd64"
      sha256 "c0d557dfa1290e9635f1094df7ad9a5a6faa7ae52fa35691579078b0e270cdb6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
