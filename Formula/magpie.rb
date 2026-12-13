class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6359/magpie-cli-darwin-arm64"
      sha256 "0cfb33dcea974ac3d9b8189b1a2c1c122401449a61310e43b9952cff294a25b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6359/magpie-cli-darwin-amd64"
      sha256 "b36b17612b25f005735d01a0fc47f8a4e06391d7ff5c00e2ad8b0c28a289fbaa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6359/magpie-cli-linux-arm64"
      sha256 "d7fcb7095046c1ab16cbd900d4a44429f2a7f06b23740beda7c88154c848254e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6359/magpie-cli-linux-amd64"
      sha256 "08bc9931ef6a8e265df5f4aa002c833ee8aa533094db519e812f084762bf4596"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
