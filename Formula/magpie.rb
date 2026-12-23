class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7265/magpie-cli-darwin-arm64"
      sha256 "96a34e3cbfd82eadca92af4a3f3a90dc321b67d81c4c4cf89106c824b9095770"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7265/magpie-cli-darwin-amd64"
      sha256 "8d3867c0d33a76cca44b68daf7f76474e1e4fadce44fe9a2f812bfb719343ffd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7265/magpie-cli-linux-arm64"
      sha256 "b0988c37f87775ac619e5bae01f2ceb6831f5703662168c767e0ab586de32e7a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7265/magpie-cli-linux-amd64"
      sha256 "e057b22af2c776bb675d1f42557aed052e05a64da7ba5ec1fcbc713e02cc3753"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
