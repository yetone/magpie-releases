class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6168/magpie-cli-darwin-arm64"
      sha256 "d44a492dcca9a5ee224495a6fa5dccaa42a186b3d36fb963c65f222ab0638bed"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6168/magpie-cli-darwin-amd64"
      sha256 "c442cc7d92779a83393fedd5a0d86be56f41a7596c918e4f7d7e03f2d7813a67"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6168/magpie-cli-linux-arm64"
      sha256 "d5c2d9dbb30a11a7a2bbe85a0f326cb52671d603a1d1dcb50747533e9cdea88e"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6168/magpie-cli-linux-amd64"
      sha256 "dbcf2690de286ed54232fdb47d0ca57c164cb91d0a025e341df7ec4d20ab9d88"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
