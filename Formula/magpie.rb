class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8121/magpie-cli-darwin-arm64"
      sha256 "8425f5fcfcecca18db052d615201aac874eb2e8645b2aaf5db0c1c7d4d734f6e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8121/magpie-cli-darwin-amd64"
      sha256 "907e1f81000886281bccaf8f109844aa99d2d3cbb5b3d2a1d6164f62e5a7f075"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8121/magpie-cli-linux-arm64"
      sha256 "ffb909ebb8b9c2eb5975cc2a2a5d4d3c401937333e8c7ac5dbed7ab44f697e7a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8121/magpie-cli-linux-amd64"
      sha256 "9b5858ec2deb2bcf44fb0b8203b5a956b7a778fc698cdb6c87a4bd581e63b29a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
