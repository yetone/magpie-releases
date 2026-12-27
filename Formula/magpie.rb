class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7871/magpie-cli-darwin-arm64"
      sha256 "2106dde79ea3543b9c58f47ad8b8d4f124c972fdd044dfefb17075252c4170d1"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7871/magpie-cli-darwin-amd64"
      sha256 "18fa256aa66de322e4789359b8da0e2ed17f852c36d60545db52dbc1fa5e01fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7871/magpie-cli-linux-arm64"
      sha256 "bfe1f07828d81279dc65df0f3077c421f80efdb8ef427aa5e01bb0649a45c112"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7871/magpie-cli-linux-amd64"
      sha256 "b525cff0f4c7898dcacd1035b6c0eb023d3ae77cf3bddbad23f3acad887f0def"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
