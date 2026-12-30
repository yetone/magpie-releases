class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8072/magpie-cli-darwin-arm64"
      sha256 "5ca4dd6518889c43a5edb2c92f43b7b64f0d4ceebcf4ec6d08c8b4169aa6dcf3"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8072/magpie-cli-darwin-amd64"
      sha256 "ea73d4ae136209e2d81d345be98a7050d3eb2bd6d92fba720808a3ed4f3aea46"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8072/magpie-cli-linux-arm64"
      sha256 "4db4592c7d65fa583e7de99abb5f77bfb1c6cd6bea30151d607745df755fa23c"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8072/magpie-cli-linux-amd64"
      sha256 "a83069b522d1af3dcff5af5767ecc2e0d44e2a250f58895fbec95324f4b2cd3d"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
