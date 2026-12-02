class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5416/magpie-cli-darwin-arm64"
      sha256 "bfdd2fc1b00364e71922b0aeb5d0b54126bde1a1a6262d2725e4ce49cfda3df4"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5416/magpie-cli-darwin-amd64"
      sha256 "f9438ae465b304594b8b03aa58b55d92b1e77a8ad58a0e15e0e8f2562d0ecd6a"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5416/magpie-cli-linux-arm64"
      sha256 "62aea83e9ef22ce4b677f02eba240581414e4c5e1c6c7eab54f57569e49f99c9"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.5416/magpie-cli-linux-amd64"
      sha256 "7363ad8d1ac17d26d4a7d33189da4b5858a9717858b4bad9eeceb68358a9b126"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
