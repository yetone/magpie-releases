class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5640/magpie-cli-darwin-arm64"
      sha256 "1ce034dbcaa49e0369564c246304c2a5f1171c3ec2d2bd320c6ccdec338135c4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5640/magpie-cli-darwin-amd64"
      sha256 "f73f3d68d497da4cf9cb5e3b90f12e8561cd460919ff50e2d3737066d41b469b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5640/magpie-cli-linux-arm64"
      sha256 "c50a0ac31badd028f002ff54e93763cc532995260c51a88be331a4016e5f8a00"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5640/magpie-cli-linux-amd64"
      sha256 "32e2cc94ae84b952b6924b48f9b6d92ebd549d1eeb3c44385015ce023aa4e135"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
