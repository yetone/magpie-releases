class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5457/magpie-cli-darwin-arm64"
      sha256 "2d2c0b66cb9602fe0b4a0d37056ad593ef007f15803af211830699c248b18fcd"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5457/magpie-cli-darwin-amd64"
      sha256 "4a64ae128869bf407889823ed6c8d975997371ebc789ae2a952610d891c98559"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5457/magpie-cli-linux-arm64"
      sha256 "f772d9c565800d6f6dbf51ed30a8671e15089d244fbfccdbd746c7cf84f70815"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5457/magpie-cli-linux-amd64"
      sha256 "69345f0df2fdfbc01ffdcf63eeee8817a69c9ae6a06f389fb13c5c42a1330c35"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
