class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5486/magpie-cli-darwin-arm64"
      sha256 "fdf6822133f001c77a49ffed8f7bf9580683d63c9b801be4f8c31e0ef2552d3e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5486/magpie-cli-darwin-amd64"
      sha256 "ad51a2c7a3cef2068af79a3cd569eb4e45317895afb04844225b00140aa2e3d4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5486/magpie-cli-linux-arm64"
      sha256 "b270fa77b234fe45e0d164451fb633cdd83477bccc1d3721a3bcde2dbedad430"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5486/magpie-cli-linux-amd64"
      sha256 "52eaeb0b4d5a5eba98bdaa1f05e36790291ea29caa9865cc3261cd92c723f812"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
