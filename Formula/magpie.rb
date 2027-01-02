class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8250/magpie-cli-darwin-arm64"
      sha256 "64e71e28ec36eef682b36ec169b547731d92c9990ca41e3db293d6defcaa94d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8250/magpie-cli-darwin-amd64"
      sha256 "85f63dac1211316e7fc46c9ec2fa350b9c4a87d43a4ffee875fddcc50f77b442"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8250/magpie-cli-linux-arm64"
      sha256 "06b773dcc7ae411601d8753f22a18959936ee1f4682684a685f38d3dcc6e146c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8250/magpie-cli-linux-amd64"
      sha256 "1d986f3d8e95b1354d898df354a486a59ef5408bc1c38b53ee8b08d9590e3365"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
