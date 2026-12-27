class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7833/magpie-cli-darwin-arm64"
      sha256 "28237acce75328b9fecc0dc03361374c9c7a98a431e5d77e373d682711518786"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7833/magpie-cli-darwin-amd64"
      sha256 "244de82650b7f0aa8b52c66ee7e3d80977dde216e96b6a0471a52cf1991ffc2e"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7833/magpie-cli-linux-arm64"
      sha256 "4b06ac4b06188cca6fcb30e35238042df1750cc50cab8d2910d7e540898404e2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7833/magpie-cli-linux-amd64"
      sha256 "6c08936a1ab27f4e29f3d182c3d1702e74e382f235bacea2874c4aaf3fb9a077"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
