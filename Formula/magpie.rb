class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8008/magpie-cli-darwin-arm64"
      sha256 "ab4a31016b40df57f5f22d7b8cbcfc7d385635633e4039c632032ce24004f460"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8008/magpie-cli-darwin-amd64"
      sha256 "f2f1636be2ce087262eb4d244cff46bf8586aee01cccef89be3150328e4308fa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8008/magpie-cli-linux-arm64"
      sha256 "b42f82ec90f49cb11b32660be84e9d62b2ad1968306b03848707352bc449f80e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8008/magpie-cli-linux-amd64"
      sha256 "2434f83b5608a78a130cf5aa391af0215f672f8e8c0ea1f7c2d4903f248c5003"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
