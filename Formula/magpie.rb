class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6115/magpie-cli-darwin-arm64"
      sha256 "79cb4074d57451bf2a6643e526067066ae695f1054bdd92201ce778e6c7f340d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6115/magpie-cli-darwin-amd64"
      sha256 "e81b19e38d46dac88e9a078b693c829be8284014b9edf31b3d556780c1881538"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6115/magpie-cli-linux-arm64"
      sha256 "60adde2c4c096c56adcea55ce07a55918a839506285e026482911b515ccc3a80"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6115/magpie-cli-linux-amd64"
      sha256 "ea51242e79eca8d907fcb85fb19ddafa2a1e9e8f70ff1eaccdf3bb439c86b1b9"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
