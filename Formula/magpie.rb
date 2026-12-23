class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7191/magpie-cli-darwin-arm64"
      sha256 "88baafb8cdd39de24c58ca6ac06e37d3bc931ee616ceb2ffcdb2eb2a6539d0d4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7191/magpie-cli-darwin-amd64"
      sha256 "8d7c33e3e20b58bad6622eb9e0f1a6e0fd6fb58ddc0f53adbe6bca40ed7bb1ce"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7191/magpie-cli-linux-arm64"
      sha256 "76026e2d23fce54b156b1c3f3d70d16ee244d6b9360c7cec511e886ca22dafa2"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7191/magpie-cli-linux-amd64"
      sha256 "4911011e1278b40973d3b03e2fb20a4dd3de3304216049ea5f3c755a685c85bc"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
