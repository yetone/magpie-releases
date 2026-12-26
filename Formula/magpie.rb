class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7773/magpie-cli-darwin-arm64"
      sha256 "7bb313d5fff112edb5fd4ca7ad08cd8a1ec6d3e01c3739bfec02763c2db227d0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7773/magpie-cli-darwin-amd64"
      sha256 "e167488e39992246fd6a813bde0b49272f4c77704a0ed9e6d78483ee172bd0e5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7773/magpie-cli-linux-arm64"
      sha256 "56d13aebeb1db36b2e208e0a10a7ecf3ec768e46b23105738865f39ba40ecde9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7773/magpie-cli-linux-amd64"
      sha256 "d0001902ce657a37022d63e2a936472b3cfcb1b3fa9c065b639c7fd9ae98b63a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
