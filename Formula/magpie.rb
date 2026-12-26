class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7746/magpie-cli-darwin-arm64"
      sha256 "b705950cdda9959c6deef0040295da3a989e066ff4838fe5d62e5984a5e13efc"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7746/magpie-cli-darwin-amd64"
      sha256 "358463f2e9956d30a4732ce9ec111c5358c4426d87949015b03b0d77ec40d169"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7746/magpie-cli-linux-arm64"
      sha256 "1c9bf5079c379aee996bbad386c40ea38c13b3f152689463230683e0d984371c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7746/magpie-cli-linux-amd64"
      sha256 "6cf822805ca65b59bd0a24d37f88e427f42826dd3d76d5b8db8c0e5e1cb2af29"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
