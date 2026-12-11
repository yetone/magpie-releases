class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6229/magpie-cli-darwin-arm64"
      sha256 "10975790120092dc263fd05a931e8e7865303caca40b2910ee5a22d313d3425c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6229/magpie-cli-darwin-amd64"
      sha256 "84e15c45dbbdee2856f4fba44d2ae5209c2869e935cd297d26e757c62c157cac"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6229/magpie-cli-linux-arm64"
      sha256 "254f2d21f983c2310a814dc1eb11c239e456bde6e1fc7058d3088f2884281ac5"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6229/magpie-cli-linux-amd64"
      sha256 "e148920856c4ec1a2c9793133549315dd30e1e548e3a43a1bd40606beb5976e3"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
