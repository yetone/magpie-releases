class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5711/magpie-cli-darwin-arm64"
      sha256 "a83beb4ed07b5e1078c955aa825d6a3093f8ccb9f3d40c2e19b060e7d46c356c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5711/magpie-cli-darwin-amd64"
      sha256 "52ba2cac05a59a1696ca9220070ffff3fdf49d3a65a898f263f1714a7ba21bfc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5711/magpie-cli-linux-arm64"
      sha256 "b217386168d8901bb6c92e5c102e0ee762c2c156700a227cc774b0ef8ffd321c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5711/magpie-cli-linux-amd64"
      sha256 "e683e7040a8786390cb99bdd4f04af3cd245cd3fc96e07c062c22d53f67ede31"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
