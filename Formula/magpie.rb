class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7846/magpie-cli-darwin-arm64"
      sha256 "edf1755eb29da5d3485a3419e7079cb0d358a2bf8cac0c2680b7e7c7969032d3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7846/magpie-cli-darwin-amd64"
      sha256 "ede9f3294a13abf3d3f4f69a471e99f5a6ba88a2c839b1dc8c9eeb7c80f1d973"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7846/magpie-cli-linux-arm64"
      sha256 "b1ad803ba1a240f7086b995a35a88d19ea35030ded441dc6df108880f4847898"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7846/magpie-cli-linux-amd64"
      sha256 "f28f3ae8f7bf25b98345a0068f94dd625dd7d17defec8e16dc7c09165881a011"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
