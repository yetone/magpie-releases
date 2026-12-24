class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7397/magpie-cli-darwin-arm64"
      sha256 "5f9a50782a4639469a362dece618e5c152afdb08bd21833d2a86c5fc0ab0bd44"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7397/magpie-cli-darwin-amd64"
      sha256 "a89e67510709682c4da1f48611b87275e6811879619ea0b810c32d2896e018f6"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7397/magpie-cli-linux-arm64"
      sha256 "31c28b1b837e606fc2fb10873d22ecf0e8c35a88bb67ee9f3bc06284c15981b8"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7397/magpie-cli-linux-amd64"
      sha256 "c8f1f541fd515b9ca1932fd6c003c06d3eabd7b2c44d24b56911ea1af2070e93"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
