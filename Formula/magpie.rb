class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5419/magpie-cli-darwin-arm64"
      sha256 "5d20b81d29db7adb12167823830c8e68cde822c0a0e6b72fd3a814b3949afc41"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5419/magpie-cli-darwin-amd64"
      sha256 "851bafb6147dd851066ab5f66f54810b7e9cdc487c385804617e2b0320997be9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5419/magpie-cli-linux-arm64"
      sha256 "81c2c1a1320a8220f408808206877e432a05140ac8823f107f42884ae9e1cbb2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5419/magpie-cli-linux-amd64"
      sha256 "588e9e9b3f472bc66a388f5f49d95211f2b81ab11e00b3d2bea4e1d481ba537a"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
