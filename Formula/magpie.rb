class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6329/magpie-cli-darwin-arm64"
      sha256 "0f2ebe40e8634350d3ea1337161f1a1082c905f8423db991a9246e72f5143c0e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6329/magpie-cli-darwin-amd64"
      sha256 "b20eaddb925c91faa9ba826e66dc12e276cb8b753a61ea4a57b0ed2d04d4332a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6329/magpie-cli-linux-arm64"
      sha256 "08d99e6122569630883fcc2b5304e4fee045ce4fd868a8c2a31f6f88d8a97f86"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6329/magpie-cli-linux-amd64"
      sha256 "9a60a675cb4fae10c7ac3c2a159a34925d1b332bf2e6fe21c12e3d33da9a0103"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
