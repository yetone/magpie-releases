class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6673/magpie-cli-darwin-arm64"
      sha256 "189c0583ae262fab1f722d3e12a921210f772005dfe76a27cf971685787d014e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6673/magpie-cli-darwin-amd64"
      sha256 "015521abef01603a9618bc5aca5bfcf7396305cdfbfd5612310098fc16ee595b"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6673/magpie-cli-linux-arm64"
      sha256 "a0ff3c3a49e7bfd88fe4c3745d4cdaf6b2c5c8b031dfe3409bbebbe48f689566"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6673/magpie-cli-linux-amd64"
      sha256 "e49eddc041a01fba3707c45e84b650b7993e7b63bcaad887b2c20d1d9930e824"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
