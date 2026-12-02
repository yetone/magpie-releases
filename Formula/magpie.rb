class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5388/magpie-cli-darwin-arm64"
      sha256 "1b8e0eb5226d15472537c91ab74e0fa37a84524b6bc634d24b99c867f114d7b3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5388/magpie-cli-darwin-amd64"
      sha256 "317d0cd92aa5f16fc0f6ab7a3b527001abb03a4ab9660ae4fa49965832f47c79"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5388/magpie-cli-linux-arm64"
      sha256 "45712b0ecc133cfe1d120819ef7d7b834866836b402aedd89198f5c3224fe1ee"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5388/magpie-cli-linux-amd64"
      sha256 "876cbf3dcf33f201749e67ef9dbf40748acadb7b88fe2cd57af5ff5596884c67"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
