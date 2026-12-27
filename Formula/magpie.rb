class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7808/magpie-cli-darwin-arm64"
      sha256 "eef9816c5f748333b2345f38e0683a1205ce8a506873b43efbe78dd26050cd6a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7808/magpie-cli-darwin-amd64"
      sha256 "da5071532039dadd25360a1bc4826b69604528c0ddb4a1664897a83034d150df"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7808/magpie-cli-linux-arm64"
      sha256 "60761f0fcd393ef5de35762e90da908ad160689460f4e2f2a31b8763b6f86646"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7808/magpie-cli-linux-amd64"
      sha256 "30fa5621b044b17d4dafdd42cf77df4eea0336e0064d82f1ca368fcbd5cf75d3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
