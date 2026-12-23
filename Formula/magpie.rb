class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7254/magpie-cli-darwin-arm64"
      sha256 "ab7ee8dcee60358262ffe8e93f99ca78d349e74858265aa00f0c55e99d22dcc1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7254/magpie-cli-darwin-amd64"
      sha256 "688295b4651f865de46707706e8364c01b0cdcf6e0bbd80b634f0a94ebc36533"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7254/magpie-cli-linux-arm64"
      sha256 "aafcaff7f11e6b07a9e1391182c52e1ba071fb4f16f45a84f6d99f0cd546f967"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7254/magpie-cli-linux-amd64"
      sha256 "5c584ff36d955e26189bb9fbc9a22266fc00dbdf9549519c607ad0c29b10cdb1"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
