class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5251/magpie-cli-darwin-arm64"
      sha256 "7d8845aef64f5f7231fcfd9ec05e2ce58bd0fcf61f84e9291deff0227f54dca0"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5251/magpie-cli-darwin-amd64"
      sha256 "22f72885b03a25b71f2c551964cac1b54b3877e731d52abb1de7d7323f8f09cc"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5251/magpie-cli-linux-arm64"
      sha256 "a8c82532af4c3f9022f42e929d03d624956b062ff9f186e4c3d2096715d63877"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5251/magpie-cli-linux-amd64"
      sha256 "d4c5c818b20d64cf7c389ddb22654ce4567a3d3d032cf9e1a00115c55bff3da4"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
