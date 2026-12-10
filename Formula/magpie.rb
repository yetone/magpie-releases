class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6131/magpie-cli-darwin-arm64"
      sha256 "36ab95553746928f673df967eb0d570d284971242cd71e495c81eabfd36ad311"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6131/magpie-cli-darwin-amd64"
      sha256 "dbd9e2e43322c50640fc5e1374b282889b5cd2bc5ced603fec50c1cdff113d72"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6131/magpie-cli-linux-arm64"
      sha256 "ec09a7b06f74341da377d6ef5f175d3ed274b892edcc414f6d2568a56ca41046"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6131/magpie-cli-linux-amd64"
      sha256 "499766b8ff0dad1ef0a5f8887d971df6c9c7be2fcab03c0a0c6b8d3ba541de4b"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
