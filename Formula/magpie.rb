class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7062/magpie-cli-darwin-arm64"
      sha256 "b4a680f4022fd7d08881ff35638841e5e11b7ec4b5f7b0117722f58bb2e6fa87"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7062/magpie-cli-darwin-amd64"
      sha256 "2e7757c40f15dcfa841fc40c4e34d0540b61be62e5e504537a35b58bd56b07e1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7062/magpie-cli-linux-arm64"
      sha256 "cd20fa41c17bec1fee207f98bdf0d667ff5224a0ff84ca5cf0ec95e1786c9743"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.7062/magpie-cli-linux-amd64"
      sha256 "b1c8c884cc88bceacb5b7a9b653bb50acf9572b0628c80c4e582a1ba720a7a2c"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
