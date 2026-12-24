class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7391/magpie-cli-darwin-arm64"
      sha256 "7f62748065126da59eaabe44ac9bdf36d87500216d79b689da8e3eb274a9e428"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7391/magpie-cli-darwin-amd64"
      sha256 "d40431971897e6d89f29019b46310ff4559b467fa1a64c617cb21a8251b751be"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7391/magpie-cli-linux-arm64"
      sha256 "3f801239d3c94b4d959adacb4e3373b5f7a8f931d88513c4b80c95399f111f00"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7391/magpie-cli-linux-amd64"
      sha256 "298ec067e22a2c6f875cb6a7718a6fb4a530398a15c9bc670948fd5bccb6be9e"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
