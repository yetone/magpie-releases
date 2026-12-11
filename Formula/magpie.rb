class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6247/magpie-cli-darwin-arm64"
      sha256 "28664904e4672b72352003a6c6cc0d1e241480821f5e77d24e44547175203b86"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6247/magpie-cli-darwin-amd64"
      sha256 "0b9336b72715ccf14cb991f59092e092f8ea333fed94ec81cc6d6f3c2e15d8f5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6247/magpie-cli-linux-arm64"
      sha256 "9616f4fa2f3ad12ad786131a6376161daf0c60d99096d5b3e89fe66a5efe1392"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6247/magpie-cli-linux-amd64"
      sha256 "dc0c5bcff6a2bcebd1413c1b23265f5dc2cfdb8777262ca8c71277b9633291c2"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
