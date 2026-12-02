class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5356/magpie-cli-darwin-arm64"
      sha256 "d2974d16b6c5c44f3d5e5d917dfe27bd6e9b9a10d9950ede86bcfae296168ff6"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5356/magpie-cli-darwin-amd64"
      sha256 "04d94b5f8fbb546fafc5ca0c96249ed1c5a65e73c204f57090f295e82fd0bc21"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5356/magpie-cli-linux-arm64"
      sha256 "0e837727215409dc5ab0065898fcc5615b74cac8a2b731bd4a53f1ad32fb32fe"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5356/magpie-cli-linux-amd64"
      sha256 "e889cb4e33967270007ce504dc66604363b39027f7f9eb976ef2a0de5fac799c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
