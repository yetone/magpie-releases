class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7958/magpie-cli-darwin-arm64"
      sha256 "699f5d5eb0d8710dae5b1b21ad83a2253362f19447cec17c4d93268e4d020a1a"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7958/magpie-cli-darwin-amd64"
      sha256 "7358fba338ecc00e6f59cbb7cc7315d8b5fc67c96af1beab4919ea7244604268"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7958/magpie-cli-linux-arm64"
      sha256 "8ff2e37ccaf75c4104790fb19c2755bb070f0e691f04f23cc85cd3b97b2d65ef"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7958/magpie-cli-linux-amd64"
      sha256 "0cb4897a818e42ae2e5ee42c9a5e87675f43d1f3dfe1ad807fa60fc38938cebf"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
