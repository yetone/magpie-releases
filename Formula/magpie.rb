class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6716/magpie-cli-darwin-arm64"
      sha256 "e52ada06b374011e4306d61d41f78d2174f783babe0d5703f93cdf6801a9377e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6716/magpie-cli-darwin-amd64"
      sha256 "782739012abc431227541e03fcb2e79a58c1af2a25bc249ecb0bf1d186ada0dd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6716/magpie-cli-linux-arm64"
      sha256 "8228263c950f1d93728fc9da2d52808e580092be8426efd39525a0868342f686"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6716/magpie-cli-linux-amd64"
      sha256 "508fe5b4b3d61c0a32981ee5987056f228b3e13c783f8e744d4b7cd0dbad78a6"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
