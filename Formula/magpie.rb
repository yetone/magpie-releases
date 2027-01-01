class Magpie < Formula
  desc "Pick the model each AI coding agent on your machine uses"
  homepage "https://usemagpie.ai/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8232/magpie-cli-darwin-arm64"
      sha256 "55dc1d5aa702494d40147fb11ad0b7f74d588e34dc3402e0b2cff5824e96061d"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8232/magpie-cli-darwin-amd64"
      sha256 "b77a9b9e261f06259e6e7750272c6fb9b068d043c2dd610bfc991d8921af56cb"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8232/magpie-cli-linux-arm64"
      sha256 "c429a09d68b2381f86eca16f54a8e52f29caa30c7c3c6d3d14278780afb62490"
    end
    on_intel do
      url "https://github.com/yetone/magpie-releases/releases/download/v0.1.8232/magpie-cli-linux-amd64"
      sha256 "d869cb1c562176788a1f58b00a6121e2677e6a2242e34fec677222adc7444d75"
    end
  end

  def install
    bin.install Dir["magpie-cli-*"].first => "magpie"
  end

  test do
    assert_match "magpie #{version}", shell_output("#{bin}/magpie --version")
  end
end
