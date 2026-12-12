class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6315/magpie-cli-darwin-arm64"
      sha256 "6bbca8be6b629584d7e15eefc3e958bdf69c2fee6d88a6c1efdd45b45a44091d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6315/magpie-cli-darwin-amd64"
      sha256 "2c5850f94c055e729b84e3f2ca3f3b753e249c6862a2926646cec388930b8cf7"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6315/magpie-cli-linux-arm64"
      sha256 "b34a3f90b02115b2bb56b76d8015cba04c3d3ae47dace0a9ee645fd990e6d4cb"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.6315/magpie-cli-linux-amd64"
      sha256 "901886e029165acc1c31a0b6a81ea92c7d5c67907bffa1db3ca28348c0024952"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
